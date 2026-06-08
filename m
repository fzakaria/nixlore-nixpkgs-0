From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragtical: use mbedtls_4
Date: Mon, 08 Jun 2026 21:27:17 +0000
Message-ID: <529673.patch.8f26b06dc362@nixpkgs.nixlore.dev>
In-Reply-To: <529673@nixpkgs.nixlore.dev>
References: <529673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529673/commits/8f26b06dc362d8d9658267b596070fb85f524852
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragtical/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index da6b86952fc6..076d89f39b3b 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -14,7 +14,7 @@
   libzip,
   lua5_4,
   luajit,
-  mbedtls,
+  mbedtls_4,
   pcre2,
   sdl3,
   sdl3-image,
@@ -26,7 +26,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "pragtical";
   version = "3.11.2";
-  pluginManagerRev = "v1.5.1";
+  pluginManagerRev = "v1.5.2";
   linenoiseRev = "e78e236c8d85c078fdd9fc4e1f08716058aa1a42";
 
   src = fetchFromGitHub {
@@ -47,14 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'revision = master' 'revision = ${finalAttrs.linenoiseRev}'
 
       ${lib.getExe meson} subprojects download \
-        colors linenoise plugins ppm widget mbedtls
-      # TODO: remove mbedtls from list once ppm supports mbedtls_4
-      # See https://github.com/pragtical/plugin-manager/issues/11
+        colors linenoise plugins ppm widget
 
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
 
-    hash = "sha256-6S4hnmSsejLr7IiZ4mtHT5ImBsVlyKFtLx9PBgv6b90=";
+    hash = "sha256-OkvtPH8XiF3nkZ66PnKm+++NWWDK1ypGmjiZYGOiIe8=";
   };
 
   strictDeps = true;
@@ -75,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     lua5_4
     luajit
-    mbedtls
+    mbedtls_4
     pcre2
     sdl3
     sdl3-image
