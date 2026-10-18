From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.4 -> 1.1.5
Date: Sun, 18 Oct 2026 03:25:49 +0000
Message-ID: <575318.r5561259754@nixpkgs.nixlore.dev>
In-Reply-To: <575318@nixpkgs.nixlore.dev>
References: <575318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575318#pullrequestreview-5561259754
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build on Darwin breaks due to new tests with `sendfile` introduced:
```
--- FAIL: TestExtractAdaptiveConcurrency (298.22s)
    --- FAIL: TestExtractAdaptiveConcurrency/flag (149.09s)
        extract_test.go:135: 
                Error Trace:    /nix/var/nix/builds/nix-19685-2096641807/source/cmd/desync/extract_test.go:135
                Error:          Received unexpected error:
                                unexpected EOF
                                http://127.0.0.1:51405/9194/91944c6d8e9ff59afe57191d17a914cdc17a9716bc31d9ad265a878dbac4dbca.cacnk
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:113
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueRetryableHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:133
                                github.com/folbricht/desync.(*RemoteHTTPBase).GetObject
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:154
                                github.com/folbricht/desync.(*RemoteHTTP).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:194
                                github.com/folbricht/desync.(*LimitedStore).GetChunk.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:70
                                github.com/folbricht/desync.(*LimitedStore).do
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:108
                                github.com/folbricht/desync.(*LimitedStore).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:69
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:27
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                                http://127.0.0.1:51405/
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:34
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                Test:           TestExtractAdaptiveConcurrency/flag
    --- FAIL: TestExtractAdaptiveConcurrency/flag_with_cache (149.13s)
        extract_test.go:135: 
                Error Trace:    /nix/var/nix/builds/nix-19685-2096641807/source/cmd/desync/extract_test.go:135
                Error:          Received unexpected error:
                                unexpected EOF
                                http://127.0.0.1:51405/12ac/12ac2ff1fff70ee61e54476925696048d36ffaebe7697f342b65a6877c68363b.cacnk
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:113
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueRetryableHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:133
                                github.com/folbricht/desync.(*RemoteHTTPBase).GetObject
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:154
                                github.com/folbricht/desync.(*RemoteHTTP).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:194
                                github.com/folbricht/desync.(*LimitedStore).GetChunk.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:70
                                github.com/folbricht/desync.(*LimitedStore).do
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:108
                                github.com/folbricht/desync.(*LimitedStore).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:69
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:27
                                github.com/folbricht/desync.Cache.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/cache.go:37
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                                http://127.0.0.1:51405/
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:34
                                github.com/folbricht/desync.Cache.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/cache.go:37
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                Test:           TestExtractAdaptiveConcurrency/flag_with_cache
--- FAIL: TestExtractAdaptiveNextToFixedStore (97.47s)
    extract_test.go:184: 
                Error Trace:    /nix/var/nix/builds/nix-19685-2096641807/source/cmd/desync/extract_test.go:184
                Error:          Received unexpected error:
                                unexpected EOF
                                http://127.0.0.1:52270/686d/686d5bf0fe02c431327829269ee90938d56921f01d0583f4fe94f1cd98c82cd8.cacnk
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:113
                                github.com/folbricht/desync.(*RemoteHTTPBase).IssueRetryableHttpRequest
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:133
                                github.com/folbricht/desync.(*RemoteHTTPBase).GetObject
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:154
                                github.com/folbricht/desync.(*RemoteHTTP).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/remotehttp.go:194
                                github.com/folbricht/desync.(*LimitedStore).GetChunk.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:70
                                github.com/folbricht/desync.(*LimitedStore).do
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:108
                                github.com/folbricht/desync.(*LimitedStore).GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/limitedstore.go:69
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:27
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                                http://127.0.0.1:52270/
                                github.com/folbricht/desync.StoreRouter.GetChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:34
                                github.com/folbricht/desync.writeChunk
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
                                github.com/folbricht/desync.AssembleFile.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
                                golang.org/x/sync/errgroup.(*Group).Go.func1
                                        /nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
                                runtime.goexit
                                        /nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
                Test:           TestExtractAdaptiveNextToFixedStore
```
