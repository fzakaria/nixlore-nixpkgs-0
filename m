From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] python3Packages.py65: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:56 +0000
Message-ID: <482889.patch.afcd4253eedb@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/afcd4253eedb43d0619a338f835d79c907c45ac4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py65/package.nix              |  5 +++
 pkgs/by-name/py/py65/unwrapped.nix            | 41 +++++++++++++++++++
 .../python-modules/py65/default.nix           | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 47 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/py/py65/package.nix
 create mode 100644 pkgs/by-name/py/py65/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/py65/default.nix

diff --git a/pkgs/by-name/py/py65/package.nix b/pkgs/by-name/py/py65/package.nix
new file mode 100644
index 000000000000..c751645493be
--- /dev/null
+++ b/pkgs/by-name/py/py65/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.py65
diff --git a/pkgs/by-name/py/py65/unwrapped.nix b/pkgs/by-name/py/py65/unwrapped.nix
new file mode 100644
index 000000000000..b6da376554b1
--- /dev/null
+++ b/pkgs/by-name/py/py65/unwrapped.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py65";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mnaberez";
+    repo = "py65";
+    tag = finalAttrs.version;
+    hash = "sha256-BMX+sMPx/YBFA4NFkaY0rl0EPicGHgb6xXVvLEIdllA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/mnaberez/py65";
+    description = "Emulate 6502-based microcomputer systems in Python";
+    longDescription = ''
+      Py65 includes a program called Py65Mon that functions as a machine
+      language monitor. This kind of program is sometimes also called a
+      debugger. Py65Mon provides a command line with many convenient commands
+      for interacting with the simulated 6502-based system.
+    '';
+    changelog = "https://github.com/mnaberez/py65/blob/${finalAttrs.src.rev}/CHANGES.txt";
+    license = lib.licenses.bsd3;
+    mainProgram = "py65mon";
+    maintainers = with lib.maintainers; [
+      tomasajt
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/py65/default.nix b/pkgs/development/python-modules/py65/default.nix
deleted file mode 100644
index b6da376554b1..000000000000
--- a/pkgs/development/python-modules/py65/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  unittestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "py65";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mnaberez";
-    repo = "py65";
-    tag = finalAttrs.version;
-    hash = "sha256-BMX+sMPx/YBFA4NFkaY0rl0EPicGHgb6xXVvLEIdllA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  meta = {
-    homepage = "https://github.com/mnaberez/py65";
-    description = "Emulate 6502-based microcomputer systems in Python";
-    longDescription = ''
-      Py65 includes a program called Py65Mon that functions as a machine
-      language monitor. This kind of program is sometimes also called a
-      debugger. Py65Mon provides a command line with many convenient commands
-      for interacting with the simulated 6502-based system.
-    '';
-    changelog = "https://github.com/mnaberez/py65/blob/${finalAttrs.src.rev}/CHANGES.txt";
-    license = lib.licenses.bsd3;
-    mainProgram = "py65mon";
-    maintainers = with lib.maintainers; [
-      tomasajt
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 194caf248325..d5dfd1acc19a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1210,8 +1210,6 @@ with pkgs;
     in
     ppsspp.override argset;
 
-  py65 = with python3.pkgs; toPythonApplication py65;
-
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
     withWayland = true;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c938f8c9e475..eb30ae01ddcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13182,7 +13182,7 @@ self: super: with self; {
 
   py4j = callPackage ../development/python-modules/py4j { };
 
-  py65 = callPackage ../development/python-modules/py65 { };
+  py65 = callPackage ../by-name/py/py65/unwrapped.nix { };
 
   py7zr = callPackage ../development/python-modules/py7zr { };
 
