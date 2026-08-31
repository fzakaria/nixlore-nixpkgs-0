From: "Cass" <44643640+cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: resolve transitive dependencies correctly
Date: Mon, 31 Aug 2026 17:23:02 +0000
Message-ID: <558476.patch.51127857f716@nixpkgs.nixlore.dev>
In-Reply-To: <558476@nixpkgs.nixlore.dev>
References: <558476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558476/commits/51127857f7167b003bfd137d3f6cadcbd00c5146
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously `paths` was calculated using `fold'`, which didn't account
for transitive depenendencies more than one level deep, e.g. fletcher
> cetz > oxifmt. Replace with calculation using `genericClosure` (this
is also used by `build-tex-env`).

Assisted-by: Claude Opus 5 (claude.ai)
---
 pkgs/by-name/ty/typst/package.nix             |  3 +
 .../ty/typst/tests/transitive-deps.nix        | 65 +++++++++++++++++++
 pkgs/by-name/ty/typst/wrapper.nix             | 21 +++++-
 3 files changed, 86 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ty/typst/tests/transitive-deps.nix

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index a021056a1980..08b28018f617 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -73,6 +73,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     packages = callPackage ./typst-packages.nix { };
     wrapper = callPackage ./wrapper.nix { };
     withPackages = ps: finalAttrs.passthru.wrapper { packages = ps; };
+    tests = {
+      transitive-deps = callPackage ./tests/transitive-deps.nix { };
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ty/typst/tests/transitive-deps.nix b/pkgs/by-name/ty/typst/tests/transitive-deps.nix
new file mode 100644
index 000000000000..bc80a4da90f9
--- /dev/null
+++ b/pkgs/by-name/ty/typst/tests/transitive-deps.nix
@@ -0,0 +1,65 @@
+{
+  runCommand,
+  buildTypstPackage,
+  typst,
+}:
+
+let
+  mkPkg =
+    pname: typstDeps: entrypointContent:
+    buildTypstPackage {
+      inherit pname typstDeps;
+      version = "0.1.0";
+      src =
+        runCommand "typst-${pname}-src"
+          {
+            manifest = ''
+              [package]
+              name = "${pname}"
+              version = "0.1.0"
+              entrypoint = "lib.typ"
+            '';
+            inherit entrypointContent;
+          }
+          ''
+            mkdir -p "$out"
+            printf '%s' "$manifest" > "$out/typst.toml"
+            printf '%s' "$entrypointContent" > "$out/lib.typ"
+          '';
+    };
+
+  leaf = mkPkg "test-leaf" [ ] ''
+    #let leaf-value = "reached the leaf"
+  '';
+
+  mid = mkPkg "test-mid" [ leaf ] ''
+    #import "@preview/test-leaf:0.1.0": leaf-value
+    #let mid-value = leaf-value
+  '';
+
+  top = mkPkg "test-top" [ mid ] ''
+    #import "@preview/test-mid:0.1.0": mid-value
+    #let top-value = mid-value
+  '';
+
+  env =
+    (typst.passthru.wrapper.override {
+      typstPackages = { inherit leaf mid top; };
+    })
+      { packages = p: [ p.top ]; };
+in
+runCommand "typst-transitive-deps"
+  {
+    nativeBuildInputs = [ env ];
+    doc = ''
+      #import "@preview/test-top:0.1.0": top-value
+      #top-value
+    '';
+  }
+  ''
+    root="${env}/lib/typst/packages/preview"
+    printf '%s' "$doc" > doc.typ
+    mkdir -p $out
+    typst compile doc.typ "$out/doc.pdf"
+    test -s "$out/doc.pdf"
+  ''
diff --git a/pkgs/by-name/ty/typst/wrapper.nix b/pkgs/by-name/ty/typst/wrapper.nix
index e7966787195c..dfddd3ee56f3 100644
--- a/pkgs/by-name/ty/typst/wrapper.nix
+++ b/pkgs/by-name/ty/typst/wrapper.nix
@@ -17,9 +17,24 @@ lib.makeOverridable (
     inherit (typst) meta;
     name = "${typst.name}-env";
 
-    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (
-      packages typstPkgs
-    );
+    paths =
+      let
+        selected = packages typstPkgs;
+      in
+      map (e: e.pkg) (
+        builtins.genericClosure {
+          startSet = map (p: {
+            key = p.outPath;
+            pkg = p;
+          }) selected;
+          operator =
+            { pkg, ... }:
+            map (d: {
+              key = d.outPath;
+              pkg = d;
+            }) (pkg.propagatedBuildInputs or [ ]);
+        }
+      );
 
     pathsToLink = [ "/lib/typst-packages" ];
 
