From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: use tag, use checkFlags directly
Date: Wed, 18 Nov 2026 23:30:38 +0000
Message-ID: <590153.patch.c010076764e9@nixpkgs.nixlore.dev>
In-Reply-To: <590153@nixpkgs.nixlore.dev>
References: <590153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590153/commits/c010076764e99696c07362657eb323c8ec4ad236
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs, we can populate checkFlags directly.
---
 pkgs/by-name/op/open62541/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index 51a18cd1804f..d9e44b22447b 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "open62541";
     repo = "open62541";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-R6v8tCtrqrrUcqs9/ZN0uV85IUA13csIoxUazvJ1+xo=";
     fetchSubmodules = true;
   };
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   cmakeFlags = [
-    (lib.cmakeFeature "OPEN62541_VERSION" finalAttrs.src.rev)
+    (lib.cmakeFeature "OPEN62541_VERSION" finalAttrs.src.tag)
     (lib.cmakeFeature "UA_NAMESPACE_ZERO" "FULL")
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
 
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests must run sequentially to avoid port collisions on localhost
   enableParallelChecking = false;
 
-  preCheck =
+  checkFlags =
     let
       disabledTests = [
         # error "Could not create a raw Ethernet socket (are you root?)"
@@ -132,9 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
       ];
       regex = "^(${builtins.concatStringsSep "|" disabledTests})\$";
     in
-    lib.optionalString (disabledTests != [ ]) ''
-      checkFlagsArray+=(ARGS="-E ${lib.escapeRegex regex}")
-    '';
+    lib.optionals (disabledTests != [ ]) [
+      "ARGS=-E ${lib.escapeRegex regex}"
+    ];
 
   postInstall =
     lib.optionalString withDoc ''
