From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] SDL_audiolib: unbundle fmt to fix build on darwin
Date: Sun, 09 Nov 2025 07:54:52 +0000
Message-ID: <459995.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/1478dc2ae23d5aedcd98138b8e54b818257e715d
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_audiolib/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 6ee67a1faeec..22f782e32fc9 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   stdenv,
   flac,
+  fmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,10 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     flac
+    fmt
   ];
 
   strictDeps = true;
 
+  postPatch = ''
+    # Remove the bundled fmt directory
+    rm -rf 3rdparty/fmt
+
+    # Patch CMakeLists.txt to replace bundled fmt with provided library
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_bundled_fmtlib()' 'find_package(fmt REQUIRED)'
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "USE_DEC_ADLMIDI" false)
     (lib.cmakeBool "USE_DEC_BASSMIDI" false)
