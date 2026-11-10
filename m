From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] syncthing: use correct GOOS/GOARCH env vars
Date: Tue, 10 Nov 2026 17:21:45 +0000
Message-ID: <586267.patch.8c8480609040@nixpkgs.nixlore.dev>
In-Reply-To: <586267@nixpkgs.nixlore.dev>
References: <586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586267/commits/8c8480609040ff4410f7bd55a227644d18171507
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 3ddea25463ee..5201a2d31861 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -54,11 +54,11 @@ buildGoModule (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     (
-      export GOOS="${pkgsBuildBuild.go.GOOS}" GOARCH="${pkgsBuildBuild.go.GOARCH}" CC=$CC_FOR_BUILD
+      export GOOS="${stdenv.buildPlatform.go.GOOS}" GOARCH="${stdenv.buildPlatform.go.GOARCH}" CC=$CC_FOR_BUILD
       go build build.go
       go generate github.com/syncthing/syncthing/lib/api/auto github.com/syncthing/syncthing/cmd/infra/strelaypoolsrv/auto
     )
-    ./build -goos ${go.GOOS} -goarch ${go.GOARCH} -no-upgrade -version v${finalAttrs.version} build ${target}
+    ./build -goos ${stdenv.hostPlatform.go.GOOS} -goarch ${stdenv.hostPlatform.go.GOARCH} -no-upgrade -version v${finalAttrs.version} build ${target}
     runHook postBuild
   '';
 
