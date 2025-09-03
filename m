From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-material-extensions: move to normal location
Date: Wed, 03 Sep 2025 00:16:27 +0000
Message-ID: <439749.patch.a9671ae0692d@nixpkgs.nixlore.dev>
In-Reply-To: <439749@nixpkgs.nixlore.dev>
References: <439749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439749/commits/a9671ae0692d66a642c2b3f98c2c4d4e855c7141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-material-extensions/default.nix    | 32 +++++++++++++++++++
 .../mkdocs-material-extensions.nix            | 32 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs-material-extensions/default.nix
 delete mode 100644 pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix

diff --git a/pkgs/development/python-modules/mkdocs-material-extensions/default.nix b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
new file mode 100644
index 000000000000..ee021b2a755b
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-material-extensions";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "facelessuser";
+    repo = "mkdocs-material-extensions";
+    tag = version;
+    hash = "sha256-/jU30Ol10/4haR3ZPJWZ3iWRfXG/RUOU1oclOYGjjAY=";
+  };
+
+  nativeBuildInputs = [ hatchling ];
+
+  doCheck = false; # Circular dependency
+
+  pythonImportsCheck = [ "materialx" ];
+
+  meta = {
+    description = "Markdown extension resources for MkDocs Material";
+    homepage = "https://github.com/facelessuser/mkdocs-material-extensions";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dandellion ];
+  };
+}
diff --git a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
deleted file mode 100644
index ee021b2a755b..000000000000
--- a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  hatchling,
-}:
-
-buildPythonPackage rec {
-  pname = "mkdocs-material-extensions";
-  version = "1.3.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "facelessuser";
-    repo = "mkdocs-material-extensions";
-    tag = version;
-    hash = "sha256-/jU30Ol10/4haR3ZPJWZ3iWRfXG/RUOU1oclOYGjjAY=";
-  };
-
-  nativeBuildInputs = [ hatchling ];
-
-  doCheck = false; # Circular dependency
-
-  pythonImportsCheck = [ "materialx" ];
-
-  meta = {
-    description = "Markdown extension resources for MkDocs Material";
-    homepage = "https://github.com/facelessuser/mkdocs-material-extensions";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dandellion ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8cc43456a6b..b5938090b6a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9946,7 +9946,7 @@ self: super: with self; {
   mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
 
   mkdocs-material-extensions =
-    callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+    callPackage ../development/python-modules/mkdocs-material-extensions
       { };
 
   mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs-mermaid2-plugin { };
