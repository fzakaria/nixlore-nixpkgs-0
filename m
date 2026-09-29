From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updateAutotoolsGnuConfigScriptsHook: move to by-name
Date: Tue, 29 Sep 2026 02:48:22 +0000
Message-ID: <568087.patch.67b640cad0ec@nixpkgs.nixlore.dev>
In-Reply-To: <568087@nixpkgs.nixlore.dev>
References: <568087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568087/commits/67b640cad0ec197d1cea26fc4418597e54998b5f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../package.nix                                | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  9 ---------
 2 files changed, 18 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix

diff --git a/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix
new file mode 100644
index 000000000000..4aae554e24a0
--- /dev/null
+++ b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  makeSetupHook,
+  gnu-config,
+  stdenv,
+  runtimeShell,
+}:
+
+makeSetupHook {
+  name = "update-autotools-gnu-config-scripts-hook";
+  substitutions = {
+    gnu_config = gnu-config.override {
+      runtimeShell =
+        if stdenv.buildPlatform == stdenv.hostPlatform then stdenv.shell else runtimeShell;
+    };
+  };
+  meta.license = lib.licenses.mit;
+} ../../../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e34e0d03e97..da1b0753a1d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -303,15 +303,6 @@ with pkgs;
   # ValueError: ZIP does not support timestamps before 1980
   ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
 
-  updateAutotoolsGnuConfigScriptsHook = makeSetupHook {
-    name = "update-autotools-gnu-config-scripts-hook";
-    substitutions = {
-      gnu_config = gnu-config.override {
-        runtimeShell = if stdenv.buildPlatform == stdenv.hostPlatform then stdenv.shell else runtimeShell;
-      };
-    };
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
 
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
