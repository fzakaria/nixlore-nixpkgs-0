From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildNimPackage: use lib.extendMkDerivation
Date: Tue, 08 Sep 2026 13:09:20 +0000
Message-ID: <561257.patch.39b949922827@nixpkgs.nixlore.dev>
In-Reply-To: <561257@nixpkgs.nixlore.dev>
References: <561257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257/commits/39b949922827b08807351eaa7d737138cb21d573
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: z-ai/glm-5.3-flash
---
 pkgs/build-support/build-nim-package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
index f953c108fd85..d37fe9059d17 100644
--- a/pkgs/build-support/build-nim-package.nix
+++ b/pkgs/build-support/build-nim-package.nix
@@ -80,10 +80,19 @@ let
 in
 buildNimPackageArgs:
 let
-  composition =
-    finalAttrs:
+  # Normalize the user-provided arguments to a fixed-point function.
+  # This supports both the plain attribute set and the function styles,
+  # where the function may either take only `finalAttrs`, or take a
+  # second argument receiving `baseAttrs`.
+  fpargs = finalAttrs: (asFunc ((asFunc buildNimPackageArgs) finalAttrs)) baseAttrs;
+in
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs: previousAttrs:
     let
-      postPkg = baseAttrs // (asFunc ((asFunc buildNimPackageArgs) finalAttrs)) baseAttrs;
+      postPkg = baseAttrs // previousAttrs;
 
       lockAttrs = lib.attrsets.optionalAttrs (builtins.hasAttr "lockFile" postPkg) (
         builtins.fromJSON (builtins.readFile postPkg.lockFile)
@@ -163,6 +172,4 @@ let
     lib.trivial.warnIf (builtins.hasAttr "nimBinOnly" attrs)
       "the nimBinOnly attribute is deprecated for buildNimPackage"
       attrs;
-
-in
-stdenv.mkDerivation composition
+} fpargs
