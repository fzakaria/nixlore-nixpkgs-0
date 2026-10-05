From: "Chenxin Yan" <yanchenxin2004@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipboard-jh: fix darwin build
Date: Mon, 05 Oct 2026 18:26:11 +0000
Message-ID: <570577.patch.ab6ed3172274@nixpkgs.nixlore.dev>
In-Reply-To: <570577@nixpkgs.nixlore.dev>
References: <570577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570577/commits/ab6ed3172274925140b5a93f359fb37e4cb22b98
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9fad6ba378 switched the package to gcc15Stdenv on every platform to work
around GCC 16. On Darwin that replaces clang with g++, which rejects the
-fobjc-arc flag upstream's CMake adds on Apple, so every object fails to
compile. Keep gcc15Stdenv for Linux only and use the default stdenv on
Darwin.

Assisted-by: pi coding agent (Anthropic claude-opus-5-5)
---
 pkgs/by-name/cl/clipboard-jh/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipboard-jh/package.nix b/pkgs/by-name/cl/clipboard-jh/package.nix
index 8281789e96b7..0321bf287a62 100644
--- a/pkgs/by-name/cl/clipboard-jh/package.nix
+++ b/pkgs/by-name/cl/clipboard-jh/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   gcc15Stdenv,
   fetchFromGitHub,
   cmake,
@@ -14,7 +15,11 @@
   openssl,
 }:
 
-gcc15Stdenv.mkDerivation (finalAttrs: {
+let
+  # GCC 16 breaks the build; Darwin needs clang for upstream's -fobjc-arc flag.
+  stdenv' = if stdenv.hostPlatform.isDarwin then stdenv else gcc15Stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "clipboard-jh";
   version = "0.10.0";
 
@@ -38,7 +43,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
   ]
-  ++ lib.optionals gcc15Stdenv.hostPlatform.isLinux [
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libffi
     wayland-protocols
     wayland
@@ -53,7 +58,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     "-DINSTALL_PREFIX=${placeholder "out"}"
   ];
 
-  postFixup = lib.optionalString gcc15Stdenv.hostPlatform.isLinux ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/cb --add-rpath $out/lib
   '';
 
