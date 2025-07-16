From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] darwinMinVersionHook: use callPackage
Date: Wed, 16 Jul 2025 20:24:55 +0000
Message-ID: <425903.patch.3ae13db5dfe4@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/3ae13db5dfe4226b1d17cf10685b03990e673d0f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/darwin-min-version-hook/default.nix    | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   | 10 +---------
 2 files changed, 16 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/darwin-min-version-hook/default.nix

diff --git a/pkgs/os-specific/darwin/darwin-min-version-hook/default.nix b/pkgs/os-specific/darwin/darwin-min-version-hook/default.nix
new file mode 100644
index 000000000000..6f23b7c76efa
--- /dev/null
+++ b/pkgs/os-specific/darwin/darwin-min-version-hook/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+}:
+
+deploymentTarget:
+
+makeSetupHook {
+  name = "darwin-deployment-target-hook-${deploymentTarget}";
+  substitutions = {
+    darwinMinVersionVariable = lib.escapeShellArg stdenv.hostPlatform.darwinMinVersionVariable;
+    deploymentTarget = lib.escapeShellArg deploymentTarget;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0a270b79ee2..5dfc473f42ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9537,15 +9537,7 @@ with pkgs;
   apple-sdk_14 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "14"; };
   apple-sdk_15 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "15"; };
 
-  darwinMinVersionHook =
-    deploymentTarget:
-    makeSetupHook {
-      name = "darwin-deployment-target-hook-${deploymentTarget}";
-      substitutions = {
-        darwinMinVersionVariable = lib.escapeShellArg stdenv.hostPlatform.darwinMinVersionVariable;
-        deploymentTarget = lib.escapeShellArg deploymentTarget;
-      };
-    } ../os-specific/darwin/darwin-min-version-hook/setup-hook.sh;
+  darwinMinVersionHook = callPackage ../os-specific/darwin/darwin-min-version-hook { };
 
   ### DEVELOPMENT / TESTING TOOLS
 
