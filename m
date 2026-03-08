From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Sun, 08 Mar 2026 17:16:16 +0000
Message-ID: <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
In-Reply-To: <497957@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957/commits/149ba40c74c421df2b6aaa56488bd3b0796992d4
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicad-netlist-reader/default.nix          | 39 +++++++++++++++++++
 .../fix-build-backend.patch                   |  8 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicad-netlist-reader/default.nix
 create mode 100644 pkgs/development/python-modules/kicad-netlist-reader/fix-build-backend.patch

diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
new file mode 100644
index 000000000000..d3c7e223a810
--- /dev/null
+++ b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kicad_netlist_reader";
+  version = "7.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peterpolidoro";
+    repo = "kicad_netlist_reader";
+    tag = finalAttrs.version;
+    hash = "sha256-tnzJP7kmmphRq/mUsFvglhB7IP3RjPdanbdysoQ7oLU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  patches = [
+    # There is a typo error in the source code
+    ./fix-build-backend.patch
+  ];
+
+  doCheck = true;
+  pythonImportsCheck = [ "kicad_netlist_reader" ];
+
+  meta = {
+    description = "KiCad python module for interpreting generic netlists which can be used to generate Bills of materials.";
+    downloadPage = "https://github.com/peterpolidoro/kicad_netlist_reader";
+    homepage = "https://github.com/janelia-python/kicad_netlist_reader";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/development/python-modules/kicad-netlist-reader/fix-build-backend.patch b/pkgs/development/python-modules/kicad-netlist-reader/fix-build-backend.patch
new file mode 100644
index 000000000000..c1c78979f46a
--- /dev/null
+++ b/pkgs/development/python-modules/kicad-netlist-reader/fix-build-backend.patch
@@ -0,0 +1,8 @@
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,4 +2,4 @@
+ # File edits may be overwritten!
+ [build-system]
+ requires = ["setuptools"]
+-build-backed = "setuptools.build_meta"
++build-backend = "setuptools.build_meta"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5b01f9fa352..a96481ed9595 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9372,6 +9372,8 @@ self: super: with self; {
 
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
+  kicad-netlist-reader = callPackage ../development/python-modules/kicad-netlist-reader { };
+
   kicad-python = callPackage ../development/python-modules/kicad-python { };
 
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
