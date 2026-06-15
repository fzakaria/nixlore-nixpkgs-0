From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/38] termpdfpy: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:40 +0000
Message-ID: <532002.patch.f7460025e5b3@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/f7460025e5b38b69fe7c1a24055fe3bb4de0adfa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ff118082422da0bd342e958c4e61ca21ad507ab)
---
 pkgs/applications/misc/termpdf.py/default.nix | 47 -------------------
 pkgs/by-name/te/termpdfpy/package.nix         | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/misc/termpdf.py/default.nix
 create mode 100644 pkgs/by-name/te/termpdfpy/package.nix

diff --git a/pkgs/applications/misc/termpdf.py/default.nix b/pkgs/applications/misc/termpdf.py/default.nix
deleted file mode 100644
index e565a54542c9..000000000000
--- a/pkgs/applications/misc/termpdf.py/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  bibtool,
-}:
-
-python3Packages.buildPythonApplication {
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
-  ]
-  ++ (with python3Packages; [
-    pybtex
-    pymupdf
-    pyperclip
-    roman
-    pagelabels
-    pdfrw
-    pynvim
-    setuptools
-  ]);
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
index 000000000000..e565a54542c9
--- /dev/null
+++ b/pkgs/by-name/te/termpdfpy/package.nix
@@ -0,0 +1,47 @@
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
+  ]
+  ++ (with python3Packages; [
+    pybtex
+    pymupdf
+    pyperclip
+    roman
+    pagelabels
+    pdfrw
+    pynvim
+    setuptools
+  ]);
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
index 8c536452fb58..ee671813175f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11533,8 +11533,6 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  termpdfpy = callPackage ../applications/misc/termpdf.py { };
-
   inherit (callPackage ../applications/networking/cluster/terraform { })
     mkTerraform
     terraform_1
