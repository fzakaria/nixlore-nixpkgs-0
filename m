From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana: Fix cross
Date: Mon, 01 Dec 2025 01:17:17 +0000
Message-ID: <466700.patch.ad8690d6089d@nixpkgs.nixlore.dev>
In-Reply-To: <466700@nixpkgs.nixlore.dev>
References: <466700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466700/commits/ad8690d6089dc125d7a3118eee65821b52856935
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/gen -rdynamic /build/go-link-507658645/go.o
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
```

Above error happens because something `go generate` uses `$CC`
which is the for host compiler
https://www.github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1763
https://www.github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1724

`CGO_DISABLED=0` used to work to disable compiler usage but it does not
work anymore.

(cherry picked from commit 756865d780f3c4403cb9dc59a08303561bfc26e7)
---
 pkgs/servers/monitoring/grafana/default.nix | 24 +++++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 3d6754de85f3..489c45db5fd5 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -7,6 +7,8 @@
   tzdata,
   wire,
   yarn-berry_4,
+  yarn-berry_4-fetcher,
+  buildPackages,
   python3,
   jq,
   moreutils,
@@ -44,7 +46,8 @@ buildGoModule (finalAttrs: {
   };
 
   missingHashes = ./missing-hashes.json;
-  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
+  # Since this is not a dependency attribute the buildPackages has to be specified.
+  offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
     hash = "sha256-CAEhdKsFMUuIs8DsJ9xSr2FRdBp4fPUWyvjC6FuiyG8=";
   };
@@ -69,17 +72,19 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     wire
     jq
     moreutils
     removeReferencesTo
     # required to run old node-gyp
-    (python3.withPackages (ps: [ ps.distutils ]))
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.distutils ]))
     faketty
     nodejs
     yarn-berry_4
-    yarn-berry_4.yarnBerryConfigHook
+    yarn-berry_4-fetcher.yarnBerryConfigHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
@@ -88,7 +93,7 @@ buildGoModule (finalAttrs: {
   overrideModAttrs = (
     old: {
       nativeBuildInputs = lib.filter (
-        x: lib.getName x != (lib.getName yarn-berry_4.yarnBerryConfigHook)
+        x: lib.getName x != (lib.getName buildPackages.yarn-berry_4-fetcher.yarnBerryConfigHook)
       ) old.nativeBuildInputs;
     }
   );
@@ -99,9 +104,14 @@ buildGoModule (finalAttrs: {
     wire gen -tags oss ./pkg/server
     wire gen -tags oss ./pkg/cmd/grafana-cli/runner
 
-    GOARCH= CGO_ENABLED=0 go generate ./kinds/gen.go
-    GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go
-
+    # ```
+    # go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
+    # aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/gen -rdynamic /build/go-link-507658645/go.o
+    # aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
+    # ```
+    # Above log is due to https://github.com/golang/go/blob/b194f5d24a71e34f147c90e4351d80ac75be55de/src/cmd/cgo/gcc.go#L1763
+    CC="$CC_FOR_BUILD" LD="$CC_FOR_BUILD" GOOS= GOARCH= CGO_ENABLED=0 go generate ./kinds/gen.go
+    CC="$CC_FOR_BUILD" LD="$LD_FOR_BUILD" GOOS= GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go
   '';
 
   postBuild = ''
