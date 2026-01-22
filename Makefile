LITEFS_VERSION=$(shell git describe --tags --always)
LITEFS_COMMIT=$(shell git rev-parse HEAD)

.PHONY: default
linux-arm64:
	GOOS=linux GOARCH=arm64 go build -ldflags "-s -w -X 'main.Version=${LITEFS_VERSION}' -X 'main.Commit=${LITEFS_COMMIT}' -extldflags '-static'" -tags osusergo,netgo,sqlite_omit_load_extension -o litefs_arm64 ./cmd/litefs 

linux-amd64:
	GOOS=linux GOARCH=amd64 go build -ldflags "-s -w -X 'main.Version=${LITEFS_VERSION}' -X 'main.Commit=${LITEFS_COMMIT}' -extldflags '-static'" -tags osusergo,netgo,sqlite_omit_load_extension -o litefs_amd64 ./cmd/litefs 

linux-loong64:
	GOOS=linux GOARCH=loong64 go build -ldflags "-s -w -X 'main.Version=${LITEFS_VERSION}' -X 'main.Commit=${LITEFS_COMMIT}' -extldflags '-static'" -tags osusergo,netgo,sqlite_omit_load_extension -o litefs_loong64 ./cmd/litefs 


.PHONY: check
check:
	errcheck ./...
	staticcheck ./...
