From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taisei: 1.4.4 -> 1.4.5
Date: Sat, 04 Jul 2026 09:49:48 +0000
Message-ID: <538335.patch.2b784cbcc642@nixpkgs.nixlore.dev>
In-Reply-To: <538335@nixpkgs.nixlore.dev>
References: <538335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538335/commits/2b784cbcc6429bff9ce993c436c0e174bb3caa47
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index 76230234dad5..6115df12f862 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -19,6 +19,7 @@
   glslang,
   libogg,
   makeBinaryWrapper,
+  gettext,
 
   # Runtime depends
   sdl3,
@@ -29,19 +30,20 @@
   zlib,
   zstd,
   spirv-cross,
+  libunibreak,
 
   gamemodeSupport ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "taisei";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "taisei-project";
     repo = "taisei";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cs66kyNSVjUZUH+ddZGjFwSUQtwqX4uuGQh+ZLv6N6o=";
+    hash = "sha256-xjEfSrtxZBBWUU8nv0fyNAofHSGVTeO3CBR/BhKSGHg=";
     fetchSubmodules = true;
   };
 
@@ -51,11 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     python3Packages.python
-    python3Packages.zstandard
     shaderc
     makeWrapper
     makeBinaryWrapper
     cmake
+    gettext
   ];
 
   buildInputs = [
@@ -70,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     mimalloc
     libogg
+    libunibreak
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     glslang
@@ -81,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin " -Dsincos=__builtin_sincos";
 
   mesonFlags = [
-    (lib.mesonEnable "vfs_zip" false)
     (lib.mesonEnable "shader_transpiler_dxbc" false)
     (lib.mesonEnable "package_data" false)
     (lib.mesonBool "b_lto" false)
