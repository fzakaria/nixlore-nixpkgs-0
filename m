From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sun, 17 Aug 2025 07:44:47 +0000
Message-ID: <433833.rc2280769979@nixpkgs.nixlore.dev>
In-Reply-To: <433833.rc2277988270@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.rc2277988270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2280769979
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -1,34 +1,62 @@
> [...]
> +    mkdir $NIX_BUILD_TOP/tkinter
> +
> +    cp -v  Modules/{_tkinter.c,tkinter.h} ../tkinter/
> +    cp -rv Modules/clinic ../tkinter/
> +    cp -rv Lib/tkinter ../tkinter/
> +
> +    pushd $NIX_BUILD_TOP/tkinter
> +    cp ${./pyproject.toml} ./pyproject.toml

You can do the following change:
```diff
diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index ba4285ca329c..4fdfac369310 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -9,6 +9,7 @@
   tk,
   tkinter,
   xvfb-run,
+  replaceVars,
 }:
 
 buildPythonPackage {
@@ -18,7 +19,14 @@ buildPythonPackage {
 
   src = python.src;
 
-  prePatch = ''
+  prePatch =
+    let
+      pyproj = replaceVars ./pyproject.toml {
+        python_version = python.version;
+        python_internal_dir = "${python}/include/${python.libPrefix}/internal";
+      };
+    in
+    ''
       mkdir $NIX_BUILD_TOP/tkinter
 
       # copy the module bits and pieces from the python source
@@ -29,11 +37,7 @@ buildPythonPackage {
       pushd $NIX_BUILD_TOP/tkinter
 
       # install our custom pyproject.toml
-    cp ${./pyproject.toml} ./pyproject.toml
-    substituteInPlace pyproject.toml \
-      --replace-fail "@python_version@" "${python.version}" \
-      --replace-fail "@python_internal_dir@" "${python}/include/${python.libPrefix}/internal"
-
+      cp ${pyproj} ./pyproject.toml
     ''
     + lib.optionalString (pythonOlder "3.13") ''
       substituteInPlace "tkinter/tix.py" --replace-fail \
```

(careful: the formatter will have to rerun, this patch is `--ignore-all-space` for better readability)
