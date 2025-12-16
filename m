From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 15:32:57 +0000
Message-ID: <471049.c3661148972@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3661148972
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, it doesn't work with your branch.
Here is the patch:
```patch
diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
index 95f5e59d68eb..1374d4a2acdb 100644
--- a/pkgs/development/python-modules/fastcan/default.nix
+++ b/pkgs/development/python-modules/fastcan/default.nix
@@ -7,9 +7,11 @@
   cython,
   meson-python,
   numpy,
-  pkg-config,
   setuptools,

+  # nativeBuildInputs
+  pkg-config,
+
   # dependencies
   scikit-learn,

@@ -39,18 +41,10 @@ buildPythonPackage rec {

   dependencies = [ scikit-learn ];

-  # move tests from inside fastcan/ to a top-level tests/ directory
-  postPatch = ''
-    mkdir -p tests
-    mv fastcan/narx/tests tests/narx
-    mv fastcan/tests tests/
-  '';
-
-  # there seems to be an import error while running tests as by default pytest runs from $PWD and
-  # ./fastcan/ gets imported before $out/.../fastcan/
-  # https://github.com/NixOS/nixpkgs/issues/255262
+  # Prevent pytest from importing the required python modules from the source instead of $out
   preCheck = ''
-    rm -rvf fastcan
+    rm -f fastcan/__init__.py
+    echo "" > fastcan/narx/__init__.py
   '';

   nativeCheckInputs = [
```
