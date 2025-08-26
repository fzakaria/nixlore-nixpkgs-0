From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taisei: 1.4.2 -> 1.4.4
Date: Tue, 26 Aug 2025 15:17:07 +0000
Message-ID: <437146.patch.aadacfb3dd5e@nixpkgs.nixlore.dev>
In-Reply-To: <437146@nixpkgs.nixlore.dev>
References: <437146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437146/commits/aadacfb3dd5ef0bd81064094dfde7ef458a47fc4
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index 20d634de5de2..10abb09c8c0f 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -12,32 +12,30 @@
   openssl,
   gamemode,
   shaderc,
-  ensureNewerSourcesForZipFilesHook,
   # Runtime depends
   glfw,
-  SDL2,
+  sdl3,
   SDL2_mixer,
   cglm,
   freetype,
   libpng,
   libwebp,
-  libzip,
   zlib,
   zstd,
   spirv-cross,
+  mimalloc,
 
   gamemodeSupport ? stdenv.hostPlatform.isLinux,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "taisei";
-  version = "1.4.2";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "taisei-project";
     repo = "taisei";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rThLz8o6IYhIBUc0b1sAQi2aF28btajcM1ScTv+qn6c=";
+    hash = "sha256-Cs66kyNSVjUZUH+ddZGjFwSUQtwqX4uuGQh+ZLv6N6o=";
     fetchSubmodules = true;
   };
 
@@ -48,24 +46,23 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3Packages.python
     python3Packages.zstandard
-    ensureNewerSourcesForZipFilesHook
     shaderc
   ];
 
   buildInputs = [
     glfw
-    SDL2
+    sdl3
     SDL2_mixer
     cglm
     freetype
     libpng
     libwebp
-    libzip
     zlib
     zstd
     opusfile
     openssl
     spirv-cross
+    mimalloc
   ]
   ++ lib.optional gamemodeSupport gamemode;
 
@@ -74,7 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "install_macos_bundle" false)
     (lib.mesonEnable "install_relocatable" false)
     (lib.mesonEnable "shader_transpiler" false)
+    (lib.mesonEnable "shader_transpiler_dxbc" false)
     (lib.mesonEnable "gamemode" gamemodeSupport)
+    (lib.mesonEnable "package_data" false)
+    (lib.mesonEnable "vfs_zip" false)
   ];
 
   preConfigure = ''
