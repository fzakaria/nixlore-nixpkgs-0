From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/38] pandoc-imagine: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:10 +0000
Message-ID: <531983.patch.d94038dc7120@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/d94038dc7120b51bb088a7e65e727e646762d31a
X-GitHub-Login: TomaSajt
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
index 000000000000..aed98010d7f3
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-imagine/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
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
+  propagatedBuildInputs = with python3Packages; [
+    pandocfilters
+    six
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
index 6dac915c6519..49558fae2ef0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2743,8 +2743,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-imagine = callPackage ../tools/misc/pandoc-imagine { };
-
   pandoc-include = callPackage ../tools/misc/pandoc-include { };
 
   pandoc-drawio-filter = callPackage ../tools/misc/pandoc-drawio-filter { };
