From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] ensureNewerSourcesHook: use callPackage
Date: Wed, 16 Jul 2025 20:24:57 +0000
Message-ID: <425903.patch.0110354675dc@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/0110354675dcd0be2690e17eafe9e039549583b9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ensure-newer-sources/default.nix          | 15 ++++++++++++++
 .../setup-hooks/ensure-newer-sources/hook.sh  |  9 +++++++++
 pkgs/top-level/all-packages.nix               | 20 +------------------
 3 files changed, 25 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/ensure-newer-sources/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh

diff --git a/pkgs/build-support/setup-hooks/ensure-newer-sources/default.nix b/pkgs/build-support/setup-hooks/ensure-newer-sources/default.nix
new file mode 100644
index 000000000000..fa175e89c81f
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/ensure-newer-sources/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  makeSetupHook,
+  findutils,
+}:
+
+{ year }:
+
+makeSetupHook {
+  name = "ensure-newer-sources-hook";
+  substitutions = {
+    find = lib.getExe findutils;
+    inherit year;
+  };
+} ./hook.sh
diff --git a/pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh b/pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh
new file mode 100644
index 000000000000..e10b21643003
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/ensure-newer-sources/hook.sh
@@ -0,0 +1,9 @@
+postUnpackHooks+=(_ensureNewerSources)
+_ensureNewerSources() {
+  local r=$sourceRoot
+
+  # Avoid passing option-looking directory to find. The example is diffoscope-269:
+  #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
+  [[ $r == -* ]] && r="./$r"
+  "@find" "$r" '!' -newermt '@year@-01-01' -exec touch -h -d '@year@-01-02' '{}' '+'
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5dfc473f42ea..d6f941df7452 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -220,25 +220,7 @@ with pkgs;
 
   appimageupdate-qt = appimageupdate.override { withQtUI = true; };
 
-  ensureNewerSourcesHook =
-    { year }:
-    makeSetupHook
-      {
-        name = "ensure-newer-sources-hook";
-      }
-      (
-        writeScript "ensure-newer-sources-hook.sh" ''
-          postUnpackHooks+=(_ensureNewerSources)
-          _ensureNewerSources() {
-            local r=$sourceRoot
-            # Avoid passing option-looking directory to find. The example is diffoscope-269:
-            #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
-            [[ $r == -* ]] && r="./$r"
-            '${findutils}/bin/find' "$r" \
-              '!' -newermt '${year}-01-01' -exec touch -h -d '${year}-01-02' '{}' '+'
-          }
-        ''
-      );
+  ensureNewerSourcesHook = callPackage ../build-support/setup-hooks/ensure-newer-sources { };
 
   alacritty-graphics = callPackage ../by-name/al/alacritty/package.nix { withGraphics = true; };
 
