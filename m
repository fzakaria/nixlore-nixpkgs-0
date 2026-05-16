From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: 8.5.2.26010301-unstable-2026-03-27 -> 8.5.3.26051504-unstable-2026-05-17
Date: Sat, 16 May 2026 02:31:58 +0000
Message-ID: <520702.patch.67e0316a36c5@nixpkgs.nixlore.dev>
In-Reply-To: <520702@nixpkgs.nixlore.dev>
References: <520702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520702/commits/67e0316a36c58319f33ecc6b34766238c411de4c
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../by-name/re/renpy/new-project-prefix.patch | 30 -------------------
 pkgs/by-name/re/renpy/package.nix             | 23 +++++---------
 .../re/renpy/steam-preinit-catch.patch        | 18 -----------
 .../re/renpy/temp-compile-modules.patch       | 14 ++++-----
 pkgs/by-name/re/renpy/update.sh               |  5 ++++
 5 files changed, 20 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/re/renpy/new-project-prefix.patch
 delete mode 100644 pkgs/by-name/re/renpy/steam-preinit-catch.patch

diff --git a/pkgs/by-name/re/renpy/new-project-prefix.patch b/pkgs/by-name/re/renpy/new-project-prefix.patch
deleted file mode 100644
index 86d14fdf2d44..000000000000
--- a/pkgs/by-name/re/renpy/new-project-prefix.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/launcher/game/gui7/code.py b/launcher/game/gui7/code.py
-index 5c1b89f23c..c8ad04b6dd 100644
---- a/launcher/game/gui7/code.py
-+++ b/launcher/game/gui7/code.py
-@@ -243,9 +243,7 @@ def quote(s):
- 
-         self.update_defines(replacements)
- 
--    def write_target(self, filename):
--
--        target = os.path.join(self.p.prefix, filename)
-+    def write_target(self, target):
- 
-         if os.path.exists(target):
- 
-@@ -421,7 +419,7 @@ def generate_gui(self, fn, defines=False):
-             self.translate_comments()
-             self.add_code(fn)
- 
--        self.write_target(fn)
-+        self.write_target(os.path.join(self.p.prefix, fn))
- 
-     def generate_code(self, fn):
- 
-@@ -439,4 +437,4 @@ def generate_code(self, fn):
- 
-         self.add_code(fn)
- 
--        self.write_target(fn)
-+        self.write_target(target)
diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 0d462441f26f..107e3a4274a6 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -70,6 +70,7 @@ let
       sphinx
       sphinx-rtd-theme
       sphinx-rtd-dark-mode
+      sphinx-tabs
     ]
   );
   pythonRunTime = python312.withPackages (
@@ -85,14 +86,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
-  # unstable version drops dependency on insecure package ecdsa
-  version = "8.5.2.26010301-unstable-2026-03-27";
+  # 8.5.3 tag is on fix branch, but we need new dependency lookup behavior (currently only on master branch)
+  version = "8.5.3.26051504-unstable-2026-05-17";
 
   src = fetchFromGitHub {
     owner = "renpy";
     repo = "renpy";
-    rev = "09eb6986ea9e5dbe64c9096ed48a638e593ea0ef";
-    hash = "sha256-w7tQbZCH7F0Npu8rD2UADxe/KzsTUdtIhJY6GH4YFAs=";
+    rev = "cb1a79e8d2e02936baaf9d3c6ec9ac28d68b9014";
+    hash = "sha256-gm+E5/fEgNFl+UU382QZpBAcOmUDhFbxj3XW/e21vxQ=";
   };
 
   __structuredAttrs = true;
@@ -128,14 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     # do not try to compile renpy files installed in nix store because we already compiled them at build phase
     ./dont-compile-system.patch
 
-    # catch error instead of crashing when trying to write steam_appid.txt to nix store
-    # https://github.com/renpy/renpy/pull/6976
-    ./steam-preinit-catch.patch
-
-    # fix write_target looking for wrong file locations when launcher creates new project
-    # https://github.com/renpy/renpy/pull/6978
-    ./new-project-prefix.patch
-
     # the distributed libs are not compatible with renpy built from source,
     # so patch the launcher to look for renpy files in renpy-dist (where bin distribution from upstream is copied to) instead of renpy
     ./distribute.patch
@@ -156,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     official = False
     nightly = False
     # Look at https://renpy.org/latest.html for what to put.
-    version_name = "In Good Health"
+    version_name = "We Can Go to the Moon"
     EOF
   '';
 
@@ -261,12 +254,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     binSrc = fetchzip {
       url = "https://www.renpy.org/dl/${finalAttrs.passthru.semver}/renpy-${finalAttrs.passthru.semver}-sdk.tar.bz2";
-      hash = "sha256-wF6Z/lA8CyaCEZg1IqpZ4mG8CF8JgNHBf5KjKIOoKVI=";
+      hash = "sha256-l91zD0n/c5E80YfgZ/m5AbIj/RKL5OFosfwz7RHu7aQ=";
     };
 
     binSrcArm = fetchzip {
       url = "https://www.renpy.org/dl/${finalAttrs.passthru.semver}/renpy-${finalAttrs.passthru.semver}-sdkarm.tar.bz2";
-      hash = "sha256-DKXghs1XIRrtAGTifMx+7XAbxiqH7qYQiaKhBaO7PBA=";
+      hash = "sha256-51+swtUfDK0on9wVVXOyzJKxHtV6m4u9X1wvpp85stI=";
     };
 
     distributedRenpy =
diff --git a/pkgs/by-name/re/renpy/steam-preinit-catch.patch b/pkgs/by-name/re/renpy/steam-preinit-catch.patch
deleted file mode 100644
index 5b9b13bd761a..000000000000
--- a/pkgs/by-name/re/renpy/steam-preinit-catch.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/renpy/common/00steam.rpy b/renpy/common/00steam.rpy
-index 00581d850..ef00deee7 100644
---- a/renpy/common/00steam.rpy
-+++ b/renpy/common/00steam.rpy
-@@ -972,8 +972,11 @@ init -1499 python in achievement:
-         steam_appid_fn = os.path.join(os.path.dirname(sys.executable), "steam_appid.txt")
- 
-         if config.steam_appid is not None:
--            with open(steam_appid_fn, "w") as f:
--                f.write(str(config.steam_appid) + "\n")
-+            try:
-+                with open(steam_appid_fn, "w") as f:
-+                    f.write(str(config.steam_appid) + "\n")
-+            except Exception as e:
-+                renpy.write_log("Failed to write steam_appid.txt: %r", e)
-         else:
-             try:
-                 os.unlink(steam_appid_fn)
diff --git a/pkgs/by-name/re/renpy/temp-compile-modules.patch b/pkgs/by-name/re/renpy/temp-compile-modules.patch
index 428db4ab1f44..cfc9f58bf147 100644
--- a/pkgs/by-name/re/renpy/temp-compile-modules.patch
+++ b/pkgs/by-name/re/renpy/temp-compile-modules.patch
@@ -1,13 +1,13 @@
 diff --git a/renpy/exports/__init__.py b/renpy/exports/__init__.py
-index 7265f1b32..dc0d0acc1 100644
+index f95c8d0ad..e312c99c5 100644
 --- a/renpy/exports/__init__.py
 +++ b/renpy/exports/__init__.py
-@@ -573,6 +573,7 @@ from renpy.exports.scriptexports import (
-     load_language,
-     load_module,
-     load_string,
-+    loaded_modules,
-     munged_filename,
+@@ -578,6 +578,7 @@ from renpy.exports.scriptexports import (
+     load_language as load_language,
+     load_module as load_module,
+     load_string as load_string,
++    loaded_modules as loaded_modules,
+     munged_filename as munged_filename,
  )
  
 diff --git a/renpy/main.py b/renpy/main.py
diff --git a/pkgs/by-name/re/renpy/update.sh b/pkgs/by-name/re/renpy/update.sh
index 7e71ac65ea80..51f78b9fc6de 100755
--- a/pkgs/by-name/re/renpy/update.sh
+++ b/pkgs/by-name/re/renpy/update.sh
@@ -3,6 +3,11 @@
 
 set -euo pipefail
 
+# so that update bot doesn't try to update renpyMinimal
+if [[ -n "${UPDATE_NIX_ATTR_PATH:-}" ]] && [[ "${UPDATE_NIX_ATTR_PATH:-}" != renpy ]];
+  exit
+fi
+
 attr() {
   nix-instantiate --eval -A renpy.$1 | tr -d '"'
 }
