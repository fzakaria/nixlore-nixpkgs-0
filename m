From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {grafana,yarn-berry_{3,4}-fetcher}: Fix cross
Date: Mon, 01 Dec 2025 01:12:02 +0000
Message-ID: <465092.c3594126253@nixpkgs.nixlore.dev>
In-Reply-To: <465092@nixpkgs.nixlore.dev>
References: <465092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465092#issuecomment-3594126253
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good and successfully tested cross builds.
> 
> I think the only missing item is your own todo, right?

It can't be backported so I'll do I'll in a separate PR

The newest force-push cleaned up the comment and unset $GOOS

```diff
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 6858d7556451..489c45db5fd5 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -104,16 +104,14 @@ buildGoModule (finalAttrs: {
     wire gen -tags oss ./pkg/server
     wire gen -tags oss ./pkg/cmd/grafana-cli/runner
 
-    # Does not check CC_FOR_BUILD or LD_FOR_BUILD:
-    # https://github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1724
     # ```
     # go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
     # aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/gen -rdynamic /build/go-link-507658645/go.o
     # aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
     # ```
     # Above log is due to https://github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1763
-    CC=$CC_FOR_BUILD LD=$CC_FOR_BUILD GOARCH= CGO_ENABLED=0 go generate ./kinds/gen.go
-    CC=$CC_FOR_BUILD LD=$LD_FOR_BUILD GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go
+    CC="$CC_FOR_BUILD" LD="$CC_FOR_BUILD" GOOS= GOARCH= CGO_ENABLED=0 go generate ./kinds/gen.go
+    CC="$CC_FOR_BUILD" LD="$LD_FOR_BUILD" GOOS= GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go
   '';
 
   postBuild = ''
```
