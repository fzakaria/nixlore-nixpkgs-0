From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgs.buildTypstPackage: Make namespaces configurable
Date: Wed, 17 Dec 2025 20:35:13 +0000
Message-ID: <471798.patch.279eaa9076e9@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798/commits/279eaa9076e929ee9b4ccbb57644b7f1f0bd2407
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-typst-package.nix | 27 ++++++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
index 13e1ddd2537c..781b4db68378 100644
--- a/pkgs/build-support/build-typst-package.nix
+++ b/pkgs/build-support/build-typst-package.nix
@@ -4,12 +4,18 @@
 }:
 
 /**
-  `buildTypstPackage` is a helper builder for typst packages.
+  `buildTypstPackage` is a helper builder for Typst packages that can be dependencies for Typst documents.
 
   # Inputs
 
-    `attrs`
-    : attrs for stdenvNoCC.mkDerivation + typstDeps (a list of `buildTypstPackage` derivations)
+    *`typstDeps`* (List of packages)
+    : A list of Typst packages that this package depends on
+
+    *`namespace`* (string; _optional_)
+    : The Typst namespace the package resides in. Defaults to "preview" as all Typst Universe packages are.
+
+    *`attrs`* (AttrSet; _optional_)
+    : All attributes passed to the mkDerivation builder
 
   # Example
   ```nix
@@ -29,22 +35,31 @@ lib.extendMkDerivation {
 
   excludeDrvArgNames = [
     "typstDeps"
+    "namespace"
   ];
 
   extendDrvArgs =
     finalAttrs:
     {
+      # Require that pname, version, and src are passed.
+      pname,
+      version,
+      src,
       typstDeps ? [ ],
+      namespace ? "preview",
       ...
     }@attrs:
     {
+      __structuredAttrs = true;
+      strictDeps = true;
+
       name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
 
       dontBuild = true;
 
       installPhase =
         let
-          outDir = "$out/lib/typst-packages/${finalAttrs.pname}/${finalAttrs.version}";
+          outDir = "$out/lib/typst/packages/${namespace}/${finalAttrs.pname}/${finalAttrs.version}";
         in
         ''
           runHook preInstall
@@ -56,7 +71,9 @@ lib.extendMkDerivation {
       propagatedBuildInputs = typstDeps;
 
       passthru = {
-        inherit typstDeps;
+        # If propagatedBuildInputs is overriden, make sure
+        # we pass the final ones thru
+        inherit (finalAttrs) propagatedBuildInputs;
       };
     };
 }
