From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragtical: 3.5.2 -> 3.6.0
Date: Wed, 16 Jul 2025 10:01:45 +0000
Message-ID: <425741.patch.d07a03cad892@nixpkgs.nixlore.dev>
In-Reply-To: <425741@nixpkgs.nixlore.dev>
References: <425741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425741/commits/d07a03cad892869177346461738ced88c48deb7d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragtical/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index a77e50810126..f94b451d40d1 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -15,13 +15,14 @@
   mbedtls_2,
   pcre2,
   SDL2,
+  xz,
   zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pragtical";
-  version = "3.5.2";
-  pluginManagerVersion = "1.2.9";
+  version = "3.6.0";
+  pluginManagerVersion = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "pragtical";
@@ -44,10 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
 
-    hash = "sha256-RT+/h5vUILlik/YqcpwgkdOJRmhGBtEHRVynjlHWunw=";
+    hash = "sha256-rJEUTLjMTv19W1wSvW2HJaxHrzrBQHiG74v8XlcqgMc=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
+    lua5_4 # needed for built-time lua bytecode generation
     meson
     ninja
     pkg-config
@@ -63,12 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls_2
     pcre2
     SDL2
+    xz
     zlib
   ];
 
-  # workaround for `libmbedx509.so.1, libmbedcrypto.so.7: error adding symbols: DSO missing from command line`
-  env.NIX_LDFLAGS = "-lmbedx509 -lmbedcrypto";
-
   mesonFlags = [ "-Duse_system_lua=true" ];
 
   meta = {
