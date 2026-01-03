From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python3Packages.doxmlparser: move into python-packages
Date: Sat, 03 Jan 2026 01:41:52 +0000
Message-ID: <476463.patch.3a6163edd0f9@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/3a6163edd0f921543504e85d2a40ddcc650b94aa
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doxmlparser/default.nix    | 33 +++++++++++++++++++
 .../documentation/doxygen/doxmlparser.nix     | 33 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/python-modules/doxmlparser/default.nix
 delete mode 100644 pkgs/development/tools/documentation/doxygen/doxmlparser.nix

diff --git a/pkgs/development/python-modules/doxmlparser/default.nix b/pkgs/development/python-modules/doxmlparser/default.nix
new file mode 100644
index 000000000000..e57b70c5201f
--- /dev/null
+++ b/pkgs/development/python-modules/doxmlparser/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  doxygen,
+  lxml,
+  setuptools,
+  six,
+}:
+buildPythonPackage rec {
+  format = "setuptools";
+  inherit (doxygen) version src;
+  pname = "doxmlparser";
+
+  sourceRoot = "${src.name}/addon/doxmlparser";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lxml
+    six
+  ];
+
+  pythonImportsCheck = [ "doxmlparser" ];
+
+  meta = {
+    inherit (doxygen.meta)
+      license
+      homepage
+      changelog
+      platforms
+      ;
+    description = "Library to parse the XML output produced by doxygen";
+  };
+}
diff --git a/pkgs/development/tools/documentation/doxygen/doxmlparser.nix b/pkgs/development/tools/documentation/doxygen/doxmlparser.nix
deleted file mode 100644
index e57b70c5201f..000000000000
--- a/pkgs/development/tools/documentation/doxygen/doxmlparser.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonPackage,
-  doxygen,
-  lxml,
-  setuptools,
-  six,
-}:
-buildPythonPackage rec {
-  format = "setuptools";
-  inherit (doxygen) version src;
-  pname = "doxmlparser";
-
-  sourceRoot = "${src.name}/addon/doxmlparser";
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    lxml
-    six
-  ];
-
-  pythonImportsCheck = [ "doxmlparser" ];
-
-  meta = {
-    inherit (doxygen.meta)
-      license
-      homepage
-      changelog
-      platforms
-      ;
-    description = "Library to parse the XML output produced by doxygen";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cce9f803536..2ed24daec215 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4572,7 +4572,7 @@ self: super: with self; {
 
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
 
-  doxmlparser = callPackage ../development/tools/documentation/doxygen/doxmlparser.nix { };
+  doxmlparser = callPackage ../development/python-modules/doxmlparser { };
 
   dparse = callPackage ../development/python-modules/dparse { };
 
