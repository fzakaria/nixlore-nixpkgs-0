From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap: fix cross-compilation from darwin
Date: Fri, 14 Nov 2025 20:01:05 +0000
Message-ID: <461685.patch.72d8267198a7@nixpkgs.nixlore.dev>
In-Reply-To: <461685@nixpkgs.nixlore.dev>
References: <461685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461685/commits/72d8267198a771d973eb83db7dfddfec8c7ab76d
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 8e3efdd4d520..22312c17de8c 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -1,10 +1,10 @@
 {
   stdenv,
   lib,
-  buildPackages,
   fetchurl,
   fetchpatch,
   runtimeShell,
+  pkgsBuildBuild,
   pkgsBuildHost,
   usePam ? !isStatic,
   pam ? null,
@@ -46,10 +46,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional usePam "pam";
 
   depsBuildBuild = [
-    buildPackages.stdenv.cc
-  ];
-
-  nativeBuildInputs = lib.optionals withGo [
+    pkgsBuildBuild.stdenv.cc
+  ]
+  ++ lib.optionals withGo [
     go
   ];
 
@@ -111,7 +110,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   disallowedReferences = lib.optionals withGo [
-    pkgsBuildHost.go
+    pkgsBuildBuild.go
   ];
 
   passthru.tests = {
