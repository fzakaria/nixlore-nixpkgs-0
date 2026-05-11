From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/43] pandoc-imagine: migrate to by-name
Date: Mon, 11 May 2026 22:15:35 +0000
Message-ID: <519173.patch.538d278d7b6b@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/538d278d7b6bf95bc1cac82043a7ba2fb02a52c8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-imagine/package.nix | 37 ++++++++++++++++++++
 pkgs/tools/misc/pandoc-imagine/default.nix | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 37 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-imagine/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-imagine/default.nix

diff --git a/pkgs/by-name/pa/pandoc-imagine/package.nix b/pkgs/by-name/pa/pandoc-imagine/package.nix
new file mode 100644
index 000000000000..54190941eae9
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-imagine/package.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromGitHub,
+  python3Packages,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-imagine";
+  version = "0.1.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    repo = "imagine";
+    owner = "hertogp";
+    rev = version;
+    sha256 = "sha256-IJAXrJakKjROF2xi9dsLvGzyGIyB+GDnx/Z7BRlwSqc=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.pandocfilters
+    python3Packages.six
+  ];
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = {
+    homepage = src.meta.homepage;
+    description = ''
+      A pandoc filter that will turn code blocks tagged with certain classes
+      into images or ASCII art
+    '';
+    license = with lib.licenses; [ mit ];
+    maintainers = [ ];
+    mainProgram = "pandoc-imagine";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-imagine/default.nix b/pkgs/tools/misc/pandoc-imagine/default.nix
deleted file mode 100644
index 8307eda4974c..000000000000
--- a/pkgs/tools/misc/pandoc-imagine/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  fetchFromGitHub,
-  buildPythonApplication,
-  lib,
-  pandocfilters,
-  six,
-}:
-
-buildPythonApplication rec {
-  pname = "pandoc-imagine";
-  version = "0.1.7";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    repo = "imagine";
-    owner = "hertogp";
-    rev = version;
-    sha256 = "sha256-IJAXrJakKjROF2xi9dsLvGzyGIyB+GDnx/Z7BRlwSqc=";
-  };
-
-  propagatedBuildInputs = [
-    pandocfilters
-    six
-  ];
-
-  # No tests in archive
-  doCheck = false;
-
-  meta = {
-    homepage = src.meta.homepage;
-    description = ''
-      A pandoc filter that will turn code blocks tagged with certain classes
-      into images or ASCII art
-    '';
-    license = with lib.licenses; [ mit ];
-    maintainers = [ ];
-    mainProgram = "pandoc-imagine";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cace8ea3ca2..1e35690f2c37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-imagine = python3Packages.callPackage ../tools/misc/pandoc-imagine { };
-
   pandoc-include = python3Packages.callPackage ../tools/misc/pandoc-include { };
 
   pandoc-drawio-filter = python3Packages.callPackage ../tools/misc/pandoc-drawio-filter { };
