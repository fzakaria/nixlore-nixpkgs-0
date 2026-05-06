From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nip2: switch to fetchFromGitHub
Date: Wed, 06 May 2026 06:59:48 +0000
Message-ID: <517158.patch.e990a2a171a4@nixpkgs.nixlore.dev>
In-Reply-To: <517158@nixpkgs.nixlore.dev>
References: <517158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517158/commits/e990a2a171a48985e563c53bd0c66f0da0f6fb63
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nip2/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nip2/package.nix b/pkgs/by-name/ni/nip2/package.nix
index 18c70f7314bb..f20cef494d57 100644
--- a/pkgs/by-name/ni/nip2/package.nix
+++ b/pkgs/by-name/ni/nip2/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch,
+  autoreconfHook,
   pkg-config,
   glib,
   libxml2,
@@ -21,9 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nip2";
   version = "8.9.1";
 
-  src = fetchurl {
-    url = "https://github.com/libvips/nip2/releases/download/v${finalAttrs.version}/nip2-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-t14m6z+5lPqpiOjgdDbKwqSWXCyrCL7zlo6BeoZtds0=";
+  src = fetchFromGitHub {
+    owner = "libvips";
+    repo = "nip2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SemlINqrqzWa7/sU6KnWiDJW8FLSYVZnCDtJNE0wjhg=";
   };
 
   patches = [
@@ -40,12 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    autoreconfHook
     bison
     flex
     pkg-config
     makeWrapper
+    glib
   ];
 
+  preAutoreconf = ''
+    glib-gettextize --force --copy
+  '';
+
   buildInputs = [
     glib
     libxml2
