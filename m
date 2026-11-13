From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: fix cross-compilation
Date: Fri, 13 Nov 2026 08:45:40 +0000
Message-ID: <587561.patch.7e344ce0c960@nixpkgs.nixlore.dev>
In-Reply-To: <587561@nixpkgs.nixlore.dev>
References: <587561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587561/commits/7e344ce0c960801d694e5c3508d68e871ce1a658
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthing/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 5201a2d31861..eb9151513ac4 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     (
-      export GOOS="${stdenv.buildPlatform.go.GOOS}" GOARCH="${stdenv.buildPlatform.go.GOARCH}" CC=$CC_FOR_BUILD
+      export GOOS="${stdenv.buildPlatform.go.GOOS}" GOARCH="${stdenv.buildPlatform.go.GOARCH}" CC="${lib.getExe pkgsBuildBuild.stdenv.cc}"
       go build build.go
       go generate github.com/syncthing/syncthing/lib/api/auto github.com/syncthing/syncthing/cmd/infra/strelaypoolsrv/auto
     )
