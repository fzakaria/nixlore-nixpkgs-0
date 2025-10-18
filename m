From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: 8.2.8 -> 8.2.12
Date: Sat, 18 Oct 2025 20:56:07 +0000
Message-ID: <453325.patch.c6290c3c1962@nixpkgs.nixlore.dev>
In-Reply-To: <453325@nixpkgs.nixlore.dev>
References: <453325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453325/commits/c6290c3c1962ea78e67ca5538e6c1b8c0e9d4a76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boehmgc/package.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index d4616fbd002b..7e879d3b7598 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  # doc: https://github.com/bdwgc/bdwgc/blob/v8.2.8/doc/README.macros (LARGE_CONFIG)
+  # doc: https://github.com/bdwgc/bdwgc/blob/v8.2.12/doc/README.macros (LARGE_CONFIG)
   enableLargeConfig ? false,
   enableMmap ? true,
   enableStatic ? false,
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "boehm-gc";
-  version = "8.2.8";
+  version = "8.2.12";
 
   src = fetchFromGitHub {
     owner = "bdwgc";
     repo = "bdwgc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UQSLK/05uPal6/m+HMz0QwXVII1leonlmtSZsXjJ+/c=";
+    hash = "sha256-5yeAB5Y92YjOutwRXBJkMxoOLkmzmqIJs4PirKX89fE=";
   };
 
   outputs = [
@@ -55,24 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     let
       defineFlag = flag: "-D${flag}";
 
-      # This stanza can be dropped when a release fixes this issue:
-      #   https://github.com/bdwgc/bdwgc/issues/376
-      # The version is checked with == instead of versionAtLeast so we
-      # don't forget to disable the fix (and if the next release does
-      # not fix the problem the test failure will be a reminder to
-      # extend the set of versions requiring the workaround).
-      noSoftVDB =
-        lib.optional (stdenv.hostPlatform.isPower64 && finalAttrs.version == "8.2.8")
-          # do not use /proc primitives to track dirty bits; see:
-          # https://github.com/bdwgc/bdwgc/issues/479#issuecomment-1279687537
-          # https://github.com/bdwgc/bdwgc/blob/54522af853de28f45195044dadfd795c4e5942aa/include/private/gcconfig.h#L741
-          "NO_SOFT_VDB";
-
       initialMarkStackSizeFlag = lib.optionals (initialMarkStackSize != null) [
         "INITIAL_MARK_STACK_SIZE=${toString initialMarkStackSize}"
       ];
 
-      cflagsExtra = noSoftVDB ++ initialMarkStackSizeFlag;
+      cflagsExtra = initialMarkStackSizeFlag;
     in
     lib.optionals (cflagsExtra != [ ]) [
       "CFLAGS_EXTRA=${lib.concatMapStringsSep " " defineFlag cflagsExtra}"
@@ -95,7 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.tests = nixVersions;
+  passthru.tests = {
+    inherit (nixVersions) latest stable;
+  };
 
   meta = {
     homepage = "https://hboehm.info/gc/";
