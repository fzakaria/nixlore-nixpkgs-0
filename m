From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 10:13:57 +0000
Message-ID: <437867.patch.694e80cad10c@nixpkgs.nixlore.dev>
In-Reply-To: <437867@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867/commits/694e80cad10ce6a232227f0e7b6fc77994c5a4ee
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes cross-evaluating the FreeBSD stdenv from Linux.
Previously, it failed due to the pam availableOn check in util-linux,
because trying to check meta.platforms for FreeBSD pam failed, since
it wasn't possible to even compute which attributes were available in
the pam derivation without evaluating stdenv.cc, which was a cyclic
dependency.  By moving these checks inwards, so that only the values
of certain attributes depend on stdenv.cc, not the whole attribute
set, we avoid the infinite recursion.

Fixes: 002e2897e6ee ("util-linux: don't build pam support on static")
---
 .../bsd/freebsd/pkgs/mkDerivation.nix         | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index aa4967e2c512..eeac3be85758 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -57,6 +57,15 @@ lib.makeOverridable (
       ++ attrs.extraNativeBuildInputs or [ ];
       buildInputs = compatIfNeeded;
 
+      preBuild =
+        lib.optionalString (stdenv'.hasCC && stdenv'.cc.isClang or false && attrs.clangFixup or true) ''
+          export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
+        ''
+        + lib.optionalString (versionData.major == 13) ''
+          export NIX_LDFLAGS="$NIX_LDFLAGS --undefined-version"
+        ''
+        + (attrs.preBuild or "");
+
       makeFlags = [
         "STRIP=-s" # flag to install, not command
       ]
@@ -77,6 +86,13 @@ lib.makeOverridable (
 
         # don't set filesystem flags that require root
         NO_FSCHG = "yes";
+
+        HAVE_LLVM = lib.optionalString stdenv'.cc.isClang or false (
+          lib.versions.major (lib.getVersion stdenv'.cc.cc)
+        );
+        HAVE_GCC = lib.optionalString stdenv'.cc.isGNU or false (
+          lib.versions.major (lib.getVersion stdenv'.cc.cc)
+        );
       }
       // lib.optionalAttrs stdenv'.hasCC {
         # TODO should CC wrapper set this?
@@ -87,12 +103,6 @@ lib.makeOverridable (
       }
       // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) { BOOTSTRAPPING = true; }
       // lib.optionalAttrs stdenv'.hostPlatform.isDarwin { MKRELRO = "no"; }
-      // lib.optionalAttrs (stdenv'.cc.isClang or false) {
-        HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
-      }
-      // lib.optionalAttrs (stdenv'.cc.isGNU or false) {
-        HAVE_GCC = lib.versions.major (lib.getVersion stdenv'.cc.cc);
-      }
       // lib.optionalAttrs (stdenv'.hostPlatform.isx86_32) { USE_SSP = "no"; }
       // (attrs.env or { });
 
@@ -113,15 +123,6 @@ lib.makeOverridable (
       dontBuild = true;
     }
     // (builtins.removeAttrs attrs [ "env" ])
-    // lib.optionalAttrs (stdenv'.hasCC && stdenv'.cc.isClang or false && attrs.clangFixup or true) {
-      preBuild = ''
-        export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
-      ''
-      + lib.optionalString (versionData.major == 13) ''
-        export NIX_LDFLAGS="$NIX_LDFLAGS --undefined-version"
-      ''
-      + (attrs.preBuild or "");
-    }
     // {
       patches =
         (lib.optionals (attrs.autoPickPatches or true) (
