From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mozart2: modernize derivation, fix hashes, enable structured attrs
Date: Sun, 19 Jul 2026 15:29:33 +0000
Message-ID: <543526.patch.ef86319729ca@nixpkgs.nixlore.dev>
In-Reply-To: <543526@nixpkgs.nixlore.dev>
References: <543526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543526/commits/ef86319729ca0b3064132d28399c1776c511cb7c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch mkDerivation to `finalAttrs` form
- Replace deprecated `sha256` with `hash`
- Update bootcompiler and source hashes
- Add `strictDeps` and `__structuredAttrs`
- Move `jre8_headless` to nativeBuildInputs
- Clean up pname/version usage in URL
---
 pkgs/development/compilers/mozart/default.nix | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index b3040351e35e..fdb960cbec92 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -16,26 +16,27 @@
 
 let
   stdenv = llvmPackages.stdenv;
-  pname = "mozart2";
-  version = "2.0.1";
 
   # This is a workaround to avoid using sbt.
   # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
   bootcompiler = fetchurl {
     url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
-    sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
+    hash = "sha256-X8Lby0vhsFO0IWZw2r5aXFRRWCaMaBXQMfn9B5EK8ME=";
   };
   emacs = emacs-nox;
-  jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mozart2";
+  version = "2.0.1";
 
   src = fetchurl {
-    url = "https://github.com/mozart/mozart2/releases/download/v${version}/${pname}-${version}-Source.zip";
-    sha256 = "1mad9z5yzzix87cdb05lmif3960vngh180s2mb66cj5gwh5h9dll";
+    url = "https://github.com/mozart/mozart2/releases/download/v${finalAttrs.version}/mozart2-${finalAttrs.version}-Source.zip";
+    hash = "sha256-lLYEC+SvSGbMqkIDFOCzG5g0XKy0gNXYQT3+78tPTdU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     ./patch-limits.diff
     (fetchpatch {
@@ -53,6 +54,7 @@ stdenv.mkDerivation {
     cmake
     makeWrapper
     unzip
+    jre8_headless
   ];
 
   cmakeFlags = [
@@ -72,7 +74,6 @@ stdenv.mkDerivation {
     boost183
     gmp
     emacs
-    jre_headless
     tcl
     tk
   ];
@@ -101,4 +102,4 @@ stdenv.mkDerivation {
     broken = stdenv.hostPlatform.isDarwin;
   };
 
-}
+})
