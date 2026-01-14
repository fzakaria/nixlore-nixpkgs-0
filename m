From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotiling: migrate to by-name and switch to PEP 517
Date: Wed, 14 Jan 2026 23:29:52 +0000
Message-ID: <480199.patch.99e5c4417477@nixpkgs.nixlore.dev>
In-Reply-To: <480199@nixpkgs.nixlore.dev>
References: <480199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480199/commits/99e5c4417477b299b78309e5c6abcd365c141574
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move autotiling to pkgs/by-name and update it to use the modern
PEP 517 build flow.

Changes:
- enable PEP 517 with `pyproject = true`
- add explicit `build-system = [ python3Packages.setuptools ]`
- switch to python3Packages.buildPythonApplication
- replace propagatedBuildInputs with explicit python3Packages.* dependencies
- use finalAttrs.version for the tag
- remove manual wiring from all-packages.nix

Brings autotiling in line with current by-name and Python packaging conventions.
---
 pkgs/by-name/au/autotiling/package.nix | 37 ++++++++++++++++++++++++++
 pkgs/misc/autotiling/default.nix       | 35 ------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/au/autotiling/package.nix
 delete mode 100644 pkgs/misc/autotiling/default.nix

diff --git a/pkgs/by-name/au/autotiling/package.nix b/pkgs/by-name/au/autotiling/package.nix
new file mode 100644
index 000000000000..5cf5011fb4e1
--- /dev/null
+++ b/pkgs/by-name/au/autotiling/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "autotiling";
+  version = "1.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "autotiling";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k+UiAGMB/fJiE+C737yGdyTpER1ciZrMkZezkcn/4yk=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
+    python3Packages.i3ipc
+    python3Packages.importlib-metadata
+  ];
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/nwg-piotr/autotiling";
+    description = "Script for sway and i3 to automatically switch the horizontal / vertical window split orientation";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ artturin ];
+    mainProgram = "autotiling";
+  };
+})
diff --git a/pkgs/misc/autotiling/default.nix b/pkgs/misc/autotiling/default.nix
deleted file mode 100644
index 2d412952bc22..000000000000
--- a/pkgs/misc/autotiling/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  i3ipc,
-  importlib-metadata,
-}:
-
-buildPythonApplication rec {
-  pname = "autotiling";
-  version = "1.9.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "nwg-piotr";
-    repo = "autotiling";
-    tag = "v${version}";
-    hash = "sha256-k+UiAGMB/fJiE+C737yGdyTpER1ciZrMkZezkcn/4yk=";
-  };
-
-  propagatedBuildInputs = [
-    i3ipc
-    importlib-metadata
-  ];
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/nwg-piotr/autotiling";
-    description = "Script for sway and i3 to automatically switch the horizontal / vertical window split orientation";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ artturin ];
-    mainProgram = "autotiling";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42f288fdd537..c1bca7d60ee6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13366,8 +13366,6 @@ with pkgs;
 
   antimicrox = libsForQt5.callPackage ../tools/misc/antimicrox { };
 
-  autotiling = python3Packages.callPackage ../misc/autotiling { };
-
   brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
 
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
