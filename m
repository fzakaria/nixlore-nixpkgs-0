From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourceHighlight: enable structuredAttrs, modernize
Date: Thu, 27 Aug 2026 10:51:01 +0000
Message-ID: <557013.patch.6b663dfc5c72@nixpkgs.nixlore.dev>
In-Reply-To: <557013@nixpkgs.nixlore.dev>
References: <557013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557013/commits/6b663dfc5c7262bd57bc9ddf8fa887a78ba82a55
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourceHighlight/package.nix | 25 ++++++++++++---------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/so/sourceHighlight/package.nix b/pkgs/by-name/so/sourceHighlight/package.nix
index 4f8099afee7f..1aefe6c81d21 100644
--- a/pkgs/by-name/so/sourceHighlight/package.nix
+++ b/pkgs/by-name/so/sourceHighlight/package.nix
@@ -8,7 +8,7 @@
   llvmPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "source-highlight";
   version = "3.1.9";
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnu/src-highlite/source-highlight-${version}.tar.gz";
+    url = "mirror://gnu/src-highlite/source-highlight-${finalAttrs.version}.tar.gz";
     sha256 = "148w47k3zswbxvhg83z38ifi85f9dqcpg7icvvw1cm6bg21x4zrs";
   };
 
@@ -53,11 +53,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  # source-highlight uses it's own binary to generate documentation.
+  # source-highlight uses its own binary to generate documentation.
   # During cross-compilation, that binary was built for the target
-  # platform architecture, so it can't run on the build host.
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    substituteInPlace Makefile.in --replace "src doc tests" "src tests"
+  # platform architecture, so it may not run on the build host.
+  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace Makefile.in --replace-fail "src doc tests" "src tests"
   '';
 
   strictDeps = true;
@@ -78,6 +78,11 @@ stdenv.mkDerivation rec {
     "--with-bash-completion=${placeholder "out"}/share/bash-completion/completions"
   ];
 
+  env = lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+    # Force linking to "libgcc" so tests pass
+    NIX_CFLAGS_COMPILE = "-lgcc";
+  };
+
   doCheck = true;
 
   enableParallelBuilding = true;
@@ -85,6 +90,8 @@ stdenv.mkDerivation rec {
   # them in parallel by make will eventually break one or more tests.
   enableParallelChecking = false;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Source code renderer with syntax highlighting";
     longDescription = ''
@@ -96,8 +103,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
-}
-// lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-  # Force linking to "libgcc" so tests pass
-  NIX_CFLAGS_COMPILE = "-lgcc";
-}
+})
