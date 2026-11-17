From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.memray: 1.19.3 -> 1.20.0
Date: Tue, 17 Nov 2026 09:43:09 +0000
Message-ID: <589427.patch.15dec6c15b1d@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/15dec6c15b1dbc5f5c28d0397ced7844f61f8100
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bloomberg/memray/releases/tag/v1.20.0
---
 .../python-modules/memray/default.nix           | 17 +++++++++++++++--
 .../memray/sys-path-site-packaegs.patch         | 17 +++++++++++++++++
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/memray/sys-path-site-packaegs.patch

diff --git a/pkgs/development/python-modules/memray/default.nix b/pkgs/development/python-modules/memray/default.nix
index 74d6c9404381..fe9561726023 100644
--- a/pkgs/development/python-modules/memray/default.nix
+++ b/pkgs/development/python-modules/memray/default.nix
@@ -1,12 +1,14 @@
 {
   lib,
   buildPythonPackage,
+  cmake,
   cython,
   distutils,
   fetchFromGitHub,
   greenlet,
   ipython,
   jinja2,
+  ninja,
   pkg-config,
   pkgconfig,
   pkgs,
@@ -15,6 +17,7 @@
   pytestCheckHook,
   pythonOlder,
   rich,
+  scikit-build-core,
   setuptools,
   stdenv,
   textual,
@@ -22,21 +25,31 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "memray";
-  version = "1.19.3";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A9XbVpuW/MlMNdFq5bbpg90GFh5c1aEWQOvGAOXyUgc=";
+    hash = "sha256-vllaJazm4sdQaJKd3FxiLl5JO8yWKvQnW2Lajhld37c=";
   };
 
+  patches = [
+    # https://github.com/bloomberg/memray/issues/1081
+    ./sys-path-site-packaegs.patch
+  ];
+
   build-system = [
+    cmake
     distutils
+    ninja
     setuptools
+    scikit-build-core
   ];
 
+  dontUseCmakeConfigure = true;
+
   __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/python-modules/memray/sys-path-site-packaegs.patch b/pkgs/development/python-modules/memray/sys-path-site-packaegs.patch
new file mode 100644
index 000000000000..6fd331293e28
--- /dev/null
+++ b/pkgs/development/python-modules/memray/sys-path-site-packaegs.patch
@@ -0,0 +1,17 @@
+diff --git a/src/memray/reporters/module_tools.py b/src/memray/reporters/module_tools.py
+index e4aa992..b60d64a 100644
+--- a/src/memray/reporters/module_tools.py
++++ b/src/memray/reporters/module_tools.py
+@@ -31,6 +31,12 @@ def get_python_path_info() -> PathInfo:
+     # Get site-packages directories
+     site_packages: List[Path] = [Path(p) for p in site.getsitepackages()]
+ 
++    site_packages.extend(
++        Path(p)
++        for p in sys.path
++        if p and Path(p).name == "site-packages"
++    )
++
+     # Get user site-packages
+     user_site = site.getusersitepackages()
+     if Path(user_site).exists():
