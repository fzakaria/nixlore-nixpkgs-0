From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pandoc-imagine: migrate to by-name
Date: Tue, 09 Jun 2026 00:00:54 +0000
Message-ID: <529707.patch.8579990ae6dc@nixpkgs.nixlore.dev>
In-Reply-To: <529707@nixpkgs.nixlore.dev>
References: <529707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529707/commits/8579990ae6dc9eb5938d9de2e38b9d08eb32a10e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-imagine/package.nix | 37 ++++++++++++++++++++++
 pkgs/tools/misc/pandoc-imagine/default.nix | 37 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-imagine/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-imagine/default.nix

diff --git a/pkgs/by-name/pa/pandoc-imagine/package.nix b/pkgs/by-name/pa/pandoc-imagine/package.nix
new file mode 100644
index 000000000000..5dce68ab4a43
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-imagine/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pandoc-imagine";
+  version = "0.1.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    repo = "imagine";
+    owner = "hertogp";
+    tag = finalAttrs.version;
+    hash = "sha256-IJAXrJakKjROF2xi9dsLvGzyGIyB+GDnx/Z7BRlwSqc=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pandocfilters
+    six
+  ];
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = {
+    homepage = finalAttrs.src.meta.homepage;
+    description = ''
+      A pandoc filter that will turn code blocks tagged with certain classes
+      into images or ASCII art
+    '';
+    license = with lib.licenses; [ mit ];
+    maintainers = [ ];
+    mainProgram = "pandoc-imagine";
+  };
+})
diff --git a/pkgs/tools/misc/pandoc-imagine/default.nix b/pkgs/tools/misc/pandoc-imagine/default.nix
deleted file mode 100644
index aed98010d7f3..000000000000
--- a/pkgs/tools/misc/pandoc-imagine/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  propagatedBuildInputs = with python3Packages; [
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
index 97441015d8da..a4bae67a4ec4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,8 +2776,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-imagine = callPackage ../tools/misc/pandoc-imagine { };
-
   pandoc-include = callPackage ../tools/misc/pandoc-include { };
 
   pandoc-drawio-filter = callPackage ../tools/misc/pandoc-drawio-filter { };
