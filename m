From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Encourage use of python3Packages rather than python3.pkgs
Date: Tue, 02 Sep 2025 19:21:55 +0000
Message-ID: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
In-Reply-To: <439689@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689/commits/f37a177e1f737592e2ec29ff29f69b957e9e5fad
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 176 ++++++++++-----------
 1 file changed, 81 insertions(+), 95 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index da76fb682b39..eeecb640d966 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -287,29 +287,27 @@ because their behaviour is different:
 The `buildPythonPackage` function has a `overridePythonAttrs` method that can be
 used to override the package. In the following example we create an environment
 where we have the `blaze` package using an older version of `pandas`. We
-override first the Python interpreter and pass `packageOverrides` which contains
-the overrides for packages in the package set.
+first override the Python package set, then instantiate an interpreter with
+that package set.
 
 ```nix
 with import <nixpkgs> { };
 
 let
-  python = pkgs.python3.override {
-    packageOverrides = self: super: {
-      pandas = super.pandas.overridePythonAttrs (
-        finalAttrs: prevAttrs: {
-          version = "0.19.1";
-          src = fetchPypi {
-            pname = "pandas";
-            inherit (finalAttrs) version;
-            hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
-          };
-        }
-      );
-    };
-  };
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      pandas = prev.pandas.overridePythonAttrs (old: rec {
+        version = "0.19.1";
+        src = fetchPypi {
+          pname = "pandas";
+          inherit version;
+          hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
+        };
+      });
+    }
+  );
 in
-(python.withPackages (ps: [ ps.blaze ])).env
+(pythonPackages.python.withPackages (ps: [ ps.blaze ])).env
 ```
 
 The next example shows a non trivial overriding of the `blas` implementation to
@@ -317,15 +315,16 @@ be used through out all of the Python package set:
 
 ```nix
 {
-  python3MyBlas = pkgs.python3.override {
-    packageOverrides = self: super: {
+  python3PackagesWithBlas = python3Packages.overrideScope (
+    final: prev: {
       # We need toPythonModule for the package set to evaluate this
-      blas = super.toPythonModule (super.pkgs.blas.override { blasProvider = super.pkgs.mkl; });
-      lapack = super.toPythonModule (super.pkgs.lapack.override { lapackProvider = super.pkgs.mkl; });
-    };
-  };
+      blas = final.toPythonModule (prev.blas.override { blasProvider = final.mkl; });
+      lapack = final.toPythonModule (prev.lapack.override { lapackProvider = final.mkl; });
+    }
+  );
 }
 ```
+This will create a new Python package set with the blas and lapack implementation set to Intel MKL.
 
 This is particularly useful for numpy and scipy users who want to gain speed with other blas implementations.
 Note that using `scipy = super.scipy.override { blas = super.pkgs.mkl; };` will likely result in
@@ -457,11 +456,10 @@ Note that overriding packages deeper in the dependency graph _can_ work, but it'
 let
   pyproject = pkgs.lib.importTOML ./pyproject.toml;
 
-  myPython = pkgs.python.override {
-    self = myPython;
-    packageOverrides = pyfinal: pyprev: {
+  myPython3Packages = pkgs.python3Packages.overrideScope (
+    final: _: {
       # An editable package with a script that loads our mutable location
-      my-editable = pyfinal.mkPythonEditablePackage {
+      my-editable = final.mkPythonEditablePackage {
         # Inherit project metadata from pyproject.toml
         pname = pyproject.project.name;
         inherit (pyproject.project) version;
@@ -472,10 +470,10 @@ let
         # Inject a script (other PEP-621 entrypoints are also accepted)
         inherit (pyproject.project) scripts;
       };
-    };
-  };
+    }
+  );
 
-  pythonEnv = myPython.withPackages (ps: [ ps.my-editable ]);
+  pythonEnv = myPython3Packages.python.withPackages (ps: [ ps.my-editable ]);
 
 in
 pkgs.mkShell { packages = [ pythonEnv ]; }
@@ -644,14 +642,6 @@ In the Nixpkgs tree Python applications can be found throughout, depending on
 what they do, and are called from the main package set. Python libraries,
 however, are in separate sets, with one set per interpreter version.
 
-The interpreters have several common attributes. One of these attributes is
-`pkgs`, which is a package set of Python libraries for this specific
-interpreter. E.g., the `toolz` package corresponding to the default interpreter
-is `python3.pkgs.toolz`, and the CPython 3.13 version is `python313.pkgs.toolz`.
-The main package set contains aliases to these package sets, e.g.
-`pythonPackages` refers to `python.pkgs` and `python313Packages` to
-`python313.pkgs`.
-
 #### Installing Python and packages {#installing-python-and-packages}
 
 The Nix and NixOS manuals explain how packages are generally installed. In the
@@ -1021,7 +1011,7 @@ information. The output of the function is a derivation.
 
 An expression for `toolz` can be found in the Nixpkgs repository. As explained
 in the introduction of this Python section, a derivation of `toolz` is available
-for each interpreter version, e.g. `python313.pkgs.toolz` refers to the `toolz`
+for each interpreter version, e.g. `python313Packages.toolz` refers to the `toolz`
 derivation corresponding to the CPython 3.13 interpreter.
 
 The above example works when you're directly working on
@@ -1036,7 +1026,7 @@ with import <nixpkgs> { };
 
 (
   let
-    my_toolz = python313.pkgs.buildPythonPackage (finalAttrs: {
+    my_toolz = python313Packages.buildPythonPackage (finalAttrs: {
       pname = "toolz";
       version = "0.10.0";
       pyproject = true;
@@ -1046,7 +1036,7 @@ with import <nixpkgs> { };
         hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
       };
 
-      build-system = [ python313.pkgs.setuptools ];
+      build-system = [ python313Packages.setuptools ];
 
       # has no tests
       doCheck = false;
@@ -1059,7 +1049,7 @@ with import <nixpkgs> { };
     });
 
   in
-  python313.withPackages (
+  python313Packages.python.withPackages (
     ps: with ps; [
       numpy
       my_toolz
@@ -1080,6 +1070,11 @@ of [`withPackages`](#python.withpackages-function) we used a `let` expression. Y
 `toolz` from the Nixpkgs package set this time, but instead took our own version
 that we introduced with the `let` expression.
 
+There is also a legacy API that can be accessed via `python3.pkgs`, which will also give access to
+the Python package set for a given interpreter. This API is not recommended to be used anymore
+because the package set at `python3.pkgs` is not spliced, while the package set at `python3Packages`
+is. This can lead to strange errors during cross-compilation, or if Python is used at build time.
+
 #### Handling dependencies {#handling-dependencies}
 
 Our example, `toolz`, does not have any dependencies on other Python packages or system libraries.
@@ -1717,27 +1712,22 @@ should also be done when packaging `A`.
 
 ### How to override a Python package? {#how-to-override-a-python-package}
 
-We can override the interpreter and pass `packageOverrides`. In the following
-example we rename the `pandas` package and build it.
+We can override the Python package set, then instantiate an interpreter with it.
+In the following example we rename the `pandas` package and build it.
 
 ```nix
 with import <nixpkgs> { };
 
-(
-  let
-    python =
-      let
-        packageOverrides = self: super: {
-          pandas = super.pandas.overridePythonAttrs (old: {
-            name = "foo";
-          });
-        };
-      in
-      pkgs.python313.override { inherit packageOverrides; };
-
-  in
-  python.withPackages (ps: [ ps.pandas ])
-).env
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      pandas = prev.pandas.overridePythonAttrs {
+        name = "foo";
+      };
+    }
+  );
+in
+(pythonPackages.python.withPackages (ps: [ ps.pandas ])).env
 ```
 
 Using `nix-build` on this expression will build an environment that contains the
@@ -1753,12 +1743,10 @@ the updated `scipy` version.
 ```nix
 with import <nixpkgs> { };
 
-(
-  let
-    packageOverrides = self: super: { scipy = super.scipy_0_17; };
-  in
-  (pkgs.python313.override { inherit packageOverrides; }).withPackages (ps: [ ps.blaze ])
-).env
+let
+  pythonPackages = python313Packages.overrideScope (_: prev: { scipy = prev.scipy_0_17; });
+in
+(pythonPackages.python.withPackages (ps: [ ps.blaze ])).env
 ```
 
 The requested package `blaze` depends on `pandas` which itself depends on `scipy`.
@@ -1772,14 +1760,16 @@ let
   pkgs = import <nixpkgs> { };
   newpkgs = import pkgs.path {
     overlays = [
-      (self: super: {
+      (_: prev: {
         python313 =
           let
-            packageOverrides = python-self: python-super: {
-              numpy = python-super.numpy_1_18;
-            };
+            pythonPackages = prev.python313Packages.overrideScope (
+              _: prev: {
+                numpy = prev.numpy_1_18;
+              }
+            );
           in
-          super.python313.override { inherit packageOverrides; };
+          pythonPackages.python3;
       })
     ];
   };
@@ -1977,19 +1967,17 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
 
 ```nix
 {
-  nixpkgs.config.packageOverrides = super: {
-    python3 = super.python3.override {
-      packageOverrides = python-self: python-super: {
-        twisted = python-super.twisted.overridePythonAttrs (oldAttrs: {
-          src = super.fetchPypi {
-            pname = "Twisted";
-            version = "19.10.0";
-            hash = "sha256-c5S6fycq5yKnTz2Wnc9Zm8TvCTvDkgOHSKSQ8XJKUV0=";
-            extension = "tar.bz2";
-          };
-        });
+  nixpkgs.config.packageOverrides = final: _: {
+    python3Packages = super.python3Packages.overrideScope (pySuper: {
+      twisted = pySuper.twisted.overridePythonAttrs {
+        src = final.fetchPypi {
+          pname = "Twisted";
+          version = "19.10.0";
+          hash = "sha256-c5S6fycq5yKnTz2Wnc9Zm8TvCTvDkgOHSKSQ8XJKUV0=";
+          extension = "tar.bz2";
+        };
       };
-    };
+    });
   };
 }
 ```
@@ -2005,7 +1993,7 @@ this snippet:
 
 ```nix
 {
-  myPythonPackages = python3Packages.override { overrides = self: super: { twisted = <...>; }; };
+  myPythonPackages = python3Packages.overrideScope (final: super: { twisted = <...>; });
 }
 ```
 
@@ -2014,19 +2002,17 @@ this snippet:
 Use the following overlay template:
 
 ```nix
-self: super: {
-  python = super.python.override {
-    packageOverrides = python-self: python-super: {
-      twisted = python-super.twisted.overrideAttrs (oldAttrs: {
-        src = super.fetchPypi {
-          pname = "Twisted";
-          version = "19.10.0";
-          hash = "sha256-c5S6fycq5yKnTz2Wnc9Zm8TvCTvDkgOHSKSQ8XJKUV0=";
-          extension = "tar.bz2";
-        };
-      });
+self: _: {
+  python3Packages = super.python3Packages.overrideScope (pySuper: {
+    twisted = pySuper.twisted.overrideAttrs {
+      src = final.fetchPypi {
+        pname = "Twisted";
+        version = "19.10.0";
+        hash = "sha256-c5S6fycq5yKnTz2Wnc9Zm8TvCTvDkgOHSKSQ8XJKUV0=";
+        extension = "tar.bz2";
+      };
     };
-  };
+  });
 }
 ```
 
