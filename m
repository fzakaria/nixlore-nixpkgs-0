From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_audiolib: fix missing ogg input, cmake deprecation warning
Date: Mon, 13 Oct 2025 18:49:13 +0000
Message-ID: <451749.patch.3eab7c2f813d@nixpkgs.nixlore.dev>
In-Reply-To: <451749@nixpkgs.nixlore.dev>
References: <451749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451749/commits/3eab7c2f813dbeac58fd219f6201115dd3f9de35
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_audiolib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 6ee67a1faeec..08a72faccdda 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   stdenv,
   flac,
+  libogg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     flac
+    libogg
   ];
 
   strictDeps = true;
@@ -49,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_DEC_XMP" false)
     (lib.cmakeBool "USE_RESAMP_SOXR" false)
     (lib.cmakeBool "USE_RESAMP_SRC" false)
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = {
