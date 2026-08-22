From: "famfo" <famfo@famfo.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fortune-python: rename from python3Packages.fortune
Date: Sat, 22 Aug 2026 12:40:16 +0000
Message-ID: <555383.patch.890511e108dc@nixpkgs.nixlore.dev>
In-Reply-To: <555383@nixpkgs.nixlore.dev>
References: <555383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555383/commits/890511e108dcf1e99f696870f00cdf9fa23fa53f
X-GitHub-Login: famfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix           |  2 +-
 .../python-modules/fortune-python/default.nix | 31 +++++++++++++++++++
 .../python-modules/fortune/default.nix        | 31 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/fortune-python/default.nix
 delete mode 100644 pkgs/development/python-modules/fortune/default.nix

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 9a1227893b5b..fd80b3791aa5 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication {
     pygobject3
     pillow
     numpy
-    fortune
+    fortune-python
   ];
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/fortune-python/default.nix b/pkgs/development/python-modules/fortune-python/default.nix
new file mode 100644
index 000000000000..03913ecef881
--- /dev/null
+++ b/pkgs/development/python-modules/fortune-python/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+  setuptools,
+}:
+let
+  version = "1.1.2";
+in
+buildPythonPackage {
+  pname = "fortune-python";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "jamesansley";
+    repo = "fortune";
+    tag = "v${version}";
+    hash = "sha256-XEWO1B+o0p7mpHprvbdBgfSQrqPuUTaotulcP3FS/Mg=";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "A rewrite of fortune in python";
+    mainProgram = "fortune";
+    homepage = "https://codeberg.org/jamesansley/fortune";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
deleted file mode 100644
index b3cad80e85ac..000000000000
--- a/pkgs/development/python-modules/fortune/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromCodeberg,
-  setuptools,
-}:
-let
-  version = "1.1.2";
-in
-buildPythonPackage {
-  pname = "fortune";
-  inherit version;
-  pyproject = true;
-
-  src = fetchFromCodeberg {
-    owner = "jamesansley";
-    repo = "fortune";
-    tag = "v${version}";
-    hash = "sha256-XEWO1B+o0p7mpHprvbdBgfSQrqPuUTaotulcP3FS/Mg=";
-  };
-
-  build-system = [ setuptools ];
-
-  meta = {
-    description = "A rewrite of fortune in python";
-    mainProgram = "fortune";
-    homepage = "https://codeberg.org/jamesansley/fortune";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c758eae7bd90..d5ff6a435d05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6414,7 +6414,7 @@ self: super: with self; {
 
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
-  fortune = callPackage ../development/python-modules/fortune { };
+  fortune-python = callPackage ../development/python-modules/fortune-python { };
 
   foss-flame = callPackage ../development/python-modules/foss-flame { };
 
