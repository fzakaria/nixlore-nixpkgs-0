From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] stdenv.mkDerivation: group the output reference checks and impure DLLs
Date: Tue, 11 Aug 2026 14:15:56 +0000
Message-ID: <551506.patch.f042c80c06a2@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/f042c80c06a29763166fc7ca72482686b4f30a75
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    sets.elements  11821097 -> 11797011   -24086
    sets.bytes    224017136 -> 223681344  -335792

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 47 ++++++++++++++++---------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 0d39c220d19b..8836eedcd51d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -847,22 +847,6 @@ let
             in
             computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
 
-          # -- Windows/Cygwin-specific attrs --
-          ${if isWindows || isCygwin then "allowedImpureDLLs" else null} =
-            allowedImpureDLLs
-            ++ optionals isCygwin [
-              "KERNEL32.dll"
-            ];
-
-          # -- Output reference checks --
-          ${if !__structuredAttrs && attrs ? disallowedReferences then "disallowedReferences" else null} =
-            map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
-          ${if !__structuredAttrs && attrs ? disallowedRequisites then "disallowedRequisites" else null} =
-            map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
-          ${if !__structuredAttrs && attrs ? allowedReferences then "allowedReferences" else null} =
-            mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
-          ${if !__structuredAttrs && attrs ? allowedRequisites then "allowedRequisites" else null} =
-            mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
           ${if __structuredAttrs then "outputChecks" else null} =
             let
               attrsOutputChecks = makeOutputChecks attrs;
@@ -902,6 +886,37 @@ let
         };
       in
       derivationArg
+      // (
+        # -- Output reference checks --
+        if
+          !__structuredAttrs
+          && (
+            attrs ? disallowedReferences
+            || attrs ? disallowedRequisites
+            || attrs ? allowedReferences
+            || attrs ? allowedRequisites
+          )
+        then
+          {
+            ${if attrs ? disallowedReferences then "disallowedReferences" else null} =
+              map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
+            ${if attrs ? disallowedRequisites then "disallowedRequisites" else null} =
+              map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
+            ${if attrs ? allowedReferences then "allowedReferences" else null} =
+              mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
+            ${if attrs ? allowedRequisites then "allowedRequisites" else null} =
+              mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+          }
+        else
+          { }
+      )
+      // (
+        # -- Windows/Cygwin-specific attrs --
+        if isWindows || isCygwin then
+          { allowedImpureDLLs = allowedImpureDLLs ++ optionals isCygwin [ "KERNEL32.dll" ]; }
+        else
+          { }
+      )
       // (
         if __contentAddressed then
           {
