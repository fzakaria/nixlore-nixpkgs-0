From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/43] termpdfpy: migrate to by-name
Date: Mon, 11 May 2026 22:16:05 +0000
Message-ID: <519173.patch.3bb542ab93b0@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/3bb542ab93b095b2891359520ba6417463a3d3a6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termpdf.py/default.nix | 53 -------------------
 pkgs/by-name/te/termpdfpy/package.nix         | 45 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/misc/termpdf.py/default.nix
 create mode 100644 pkgs/by-name/te/termpdfpy/package.nix

diff --git a/pkgs/applications/misc/termpdf.py/default.nix b/pkgs/applications/misc/termpdf.py/default.nix
deleted file mode 100644
index b09cc763abec..000000000000
--- a/pkgs/applications/misc/termpdf.py/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  bibtool,
-  pybtex,
-  pymupdf,
-  pynvim,
-  pyperclip,
-  roman,
-  pdfrw,
-  pagelabels,
-  setuptools,
-}:
-
-buildPythonApplication {
-  pname = "termpdf.py";
-  version = "2022-03-28";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "dsanson";
-    repo = "termpdf.py";
-    rev = "e7bd0824cb7d340b8dba7d862e696dba9cb5e5e2";
-    sha256 = "HLQZBaDoZFVBs4JfJcwhrLx8pxdEI56/iTpUjT5pBhk=";
-  };
-
-  propagatedBuildInputs = [
-    bibtool
-    pybtex
-    pymupdf
-    pyperclip
-    roman
-    pagelabels
-    pdfrw
-    pynvim
-    setuptools
-  ];
-
-  # upstream doesn't contain tests
-  doCheck = false;
-
-  meta = {
-    description = ''
-      A graphical pdf (and epub, cbz, ...) reader that works
-      inside the kitty terminal.
-    '';
-    mainProgram = "termpdf.py";
-    homepage = "https://github.com/dsanson/termpdf.py";
-    maintainers = with lib.maintainers; [ teto ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/by-name/te/termpdfpy/package.nix b/pkgs/by-name/te/termpdfpy/package.nix
new file mode 100644
index 000000000000..2001d828d9f5
--- /dev/null
+++ b/pkgs/by-name/te/termpdfpy/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  bibtool,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "termpdf.py";
+  version = "2022-03-28";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dsanson";
+    repo = "termpdf.py";
+    rev = "e7bd0824cb7d340b8dba7d862e696dba9cb5e5e2";
+    sha256 = "HLQZBaDoZFVBs4JfJcwhrLx8pxdEI56/iTpUjT5pBhk=";
+  };
+
+  propagatedBuildInputs = [
+    bibtool
+    python3Packages.pybtex
+    python3Packages.pymupdf
+    python3Packages.pyperclip
+    python3Packages.roman
+    python3Packages.pagelabels
+    python3Packages.pdfrw
+    python3Packages.pynvim
+    python3Packages.setuptools
+  ];
+
+  # upstream doesn't contain tests
+  doCheck = false;
+
+  meta = {
+    description = ''
+      A graphical pdf (and epub, cbz, ...) reader that works
+      inside the kitty terminal.
+    '';
+    mainProgram = "termpdf.py";
+    homepage = "https://github.com/dsanson/termpdf.py";
+    maintainers = with lib.maintainers; [ teto ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90fb07b1cdab..3af7972025ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11733,8 +11733,6 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py { };
-
   inherit (callPackage ../applications/networking/cluster/terraform { })
     mkTerraform
     terraform_1
