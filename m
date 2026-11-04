From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] arrow-adbc: 24 -> 25
Date: Wed, 04 Nov 2026 01:48:34 +0000
Message-ID: <582952.patch.2adb560a8ab8@nixpkgs.nixlore.dev>
In-Reply-To: <582952@nixpkgs.nixlore.dev>
References: <582952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582952/commits/2adb560a8ab8dca1091d62a12b668ad21fd7a843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/apache/arrow-adbc/blob/refs/tags/apache-arrow-adbc-25/CHANGELOG.md
---
 pkgs/by-name/ar/arrow-adbc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
index aa111084954c..cc47bd159438 100644
--- a/pkgs/by-name/ar/arrow-adbc/package.nix
+++ b/pkgs/by-name/ar/arrow-adbc/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "arrow-adbc";
-  version = "24";
+  version = "25";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -30,10 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "arrow-adbc";
     tag = "apache-arrow-adbc-${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-iwYm65b1jVZEtChwqSPNqvsGY8IlVed8ORWBfe4witk=";
+    hash = "sha256-I0fWM6PDVFQ+y16pNNNkaVw+s6liwl+L0vZ/pIWouOU=";
   };
 
-  vendorHash = "sha256-vVGOa2yUlKShIpW+eM2cgFktNCPZX5fbxlZ8O83aE/E=";
+  vendorHash = "sha256-j2ofergP9KO6iYmybVh06xNS+NsvSpGxs7x1HhTapIs=";
 
   # We are building the C project
   preConfigure = ''
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `goModules` path and other GO[A-Z] environment variables. Ideally, there
   # should be setup hooks for the mechanisms of buildGoModule, that would make
   # it easier.
-  modRoot = "../../go/adbc";
+  modRoot = "../../go/driver";
   inherit (finalAttrs.finalPackage.passthru.go-package) goModules;
   preBuild =
     (lib.pipe finalAttrs.finalPackage.passthru.go-package.configurePhase [
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
         src
         vendorHash
         ;
-      sourceRoot = "${finalAttrs.src.name}/go/adbc";
+      sourceRoot = "${finalAttrs.src.name}/go/driver";
       # This derivation is not really evaluated anyway, but it is used to
       # update the vendorHash...
       dontBuild = true;
