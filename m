From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] mesonEmulatorHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:48 +0000
Message-ID: <425903.patch.ba49643c29c3@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/ba49643c29c35711fc5802de301d6dde4e7eb634
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/emulator-hook.sh        |  5 ----
 pkgs/by-name/me/mesonEmulatorHook/hook.sh     |  5 ++++
 pkgs/by-name/me/mesonEmulatorHook/package.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 25 -----------------
 4 files changed, 32 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/me/meson/emulator-hook.sh
 create mode 100644 pkgs/by-name/me/mesonEmulatorHook/hook.sh
 create mode 100644 pkgs/by-name/me/mesonEmulatorHook/package.nix

diff --git a/pkgs/by-name/me/meson/emulator-hook.sh b/pkgs/by-name/me/meson/emulator-hook.sh
deleted file mode 100644
index 4f08087cf5f5..000000000000
--- a/pkgs/by-name/me/meson/emulator-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-add_meson_exe_wrapper_cross_flag() {
-  mesonFlagsArray+=(--cross-file=@crossFile@)
-}
-
-preConfigureHooks+=(add_meson_exe_wrapper_cross_flag)
diff --git a/pkgs/by-name/me/mesonEmulatorHook/hook.sh b/pkgs/by-name/me/mesonEmulatorHook/hook.sh
new file mode 100644
index 000000000000..4f08087cf5f5
--- /dev/null
+++ b/pkgs/by-name/me/mesonEmulatorHook/hook.sh
@@ -0,0 +1,5 @@
+add_meson_exe_wrapper_cross_flag() {
+  mesonFlagsArray+=(--cross-file=@crossFile@)
+}
+
+preConfigureHooks+=(add_meson_exe_wrapper_cross_flag)
diff --git a/pkgs/by-name/me/mesonEmulatorHook/package.nix b/pkgs/by-name/me/mesonEmulatorHook/package.nix
new file mode 100644
index 000000000000..0605ef42f23a
--- /dev/null
+++ b/pkgs/by-name/me/mesonEmulatorHook/package.nix
@@ -0,0 +1,27 @@
+# While building documentation, meson may want to run binaries for host, which needs an emulator.
+# Example of an error which this fixes
+# [Errno 8] Exec format error: './gdk3-scan'
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  writeText,
+  pkgs,
+}:
+
+let
+  hook =
+    assert lib.assertMsg (!stdenv.hostPlatform.canExecute stdenv.targetPlatform)
+      "mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed; however you are attempting to use it in a situation where ${stdenv.hostPlatform.config} can execute ${stdenv.targetPlatform.config}. Consider only adding mesonEmulatorHook according to a conditional based canExecute in your package expression.";
+    ./hook.sh;
+in
+
+makeSetupHook {
+  name = "mesonEmulatorHook";
+  substitutions = {
+    crossFile = writeText "cross-file.conf" ''
+      [binaries]
+      exe_wrapper = '${lib.escape [ "'" "\\" ] (stdenv.targetPlatform.emulator pkgs)}'
+    '';
+  };
+} hook
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 681e7b8202b5..e7a01f16158d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2103,31 +2103,6 @@ with pkgs;
 
   materialx = with python3Packages; toPythonApplication materialx;
 
-  # while building documentation meson may want to run binaries for host
-  # which needs an emulator
-  # example of an error which this fixes
-  # [Errno 8] Exec format error: './gdk3-scan'
-  mesonEmulatorHook =
-    makeSetupHook
-      {
-        name = "mesonEmulatorHook";
-        substitutions = {
-          crossFile = writeText "cross-file.conf" ''
-            [binaries]
-            exe_wrapper = '${lib.escape [ "'" "\\" ] (stdenv.targetPlatform.emulator pkgs)}'
-          '';
-        };
-      }
-      # The throw is moved into the `makeSetupHook` derivation, so that its
-      # outer level, but not its outPath can still be evaluated if the condition
-      # doesn't hold. This ensures that splicing still can work correctly.
-      (
-        if (!stdenv.hostPlatform.canExecute stdenv.targetPlatform) then
-          ../by-name/me/meson/emulator-hook.sh
-        else
-          throw "mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed; however you are attempting to use it in a situation where ${stdenv.hostPlatform.config} can execute ${stdenv.targetPlatform.config}. Consider only adding mesonEmulatorHook according to a conditional based canExecute in your package expression."
-      );
-
   mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
 
   mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
