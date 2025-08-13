From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 00:57:33 +0000
Message-ID: <433247.patch.a45624c2e224@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/a45624c2e224566ffb6ae62c94b37934a83428f7
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/build123d/default.nix      | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/build123d/default.nix

diff --git a/pkgs/development/python-modules/build123d/default.nix b/pkgs/development/python-modules/build123d/default.nix
new file mode 100644
index 000000000000..b79ed1893a98
--- /dev/null
+++ b/pkgs/development/python-modules/build123d/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools-scm,
+  anytree,
+  ezdxf,
+  ipython,
+  numpy,
+  cadquery-ocp,
+  ocpsvg,
+  ocp-gordon,
+  lib3mf,
+  sympy,
+  scipy,
+  svgpathtools,
+  trianglesolver,
+  webcolors,
+}:
+let
+  pname = "build123d";
+  version = "0.10.0";
+  src = fetchFromGitHub {
+    owner = "gumyr";
+    repo = "build123d";
+    tag = "v${version}";
+    hash = "sha256-EhV6/ZTBp9XxWY1CgNKESikgTnAk9xaF0g/bYEQPf20=";
+  };
+in
+buildPythonPackage {
+  inherit src pname version;
+  pyproject = true;
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    anytree
+    ezdxf
+    ipython
+    numpy
+    cadquery-ocp
+    ocpsvg
+    ocp-gordon
+    lib3mf
+    scipy
+    sympy
+    svgpathtools
+    trianglesolver
+    webcolors
+  ];
+
+  pythonRelaxDeps = [
+    "ipython"
+    "webcolors"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # These attempt to access the network
+    "test_assembly_with_oriented_parts"
+    "test_move_single_object"
+    "test_single_label_color"
+    "test_single_object"
+  ];
+
+  meta = {
+    description = "python CAD programming library";
+    homepage = "https://github.com/gumyr/build123d";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tnytown ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd87d4932814..3fc109bba19f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2333,6 +2333,8 @@ self: super: with self; {
 
   build = callPackage ../development/python-modules/build { };
 
+  build123d = callPackage ../development/python-modules/build123d { };
+
   buildcatrust = callPackage ../development/python-modules/buildcatrust { };
 
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
