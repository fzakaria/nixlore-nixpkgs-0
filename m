From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] addBinToPathHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:24 +0000
Message-ID: <425903.patch.bb115fa0941d@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/bb115fa0941d504f1a869b5c71af283e773da25d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/add-bin-to-path.sh | 12 ------------
 pkgs/by-name/ad/addBinToPathHook/hook.sh          | 12 ++++++++++++
 pkgs/by-name/ad/addBinToPathHook/package.nix      |  3 +++
 pkgs/top-level/all-packages.nix                   |  7 -------
 4 files changed, 15 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/add-bin-to-path.sh
 create mode 100644 pkgs/by-name/ad/addBinToPathHook/hook.sh
 create mode 100644 pkgs/by-name/ad/addBinToPathHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
deleted file mode 100644
index 08cd43bf2902..000000000000
--- a/pkgs/build-support/setup-hooks/add-bin-to-path.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-# shellcheck shell=bash
-# This setup hook add $out/bin to the PATH environment variable.
-
-export PATH
-
-addBinToPath () {
-    # shellcheck disable=SC2154
-    PATH="$out/bin:$PATH"
-    export PATH
-}
-
-postHooks+=(addBinToPath)
diff --git a/pkgs/by-name/ad/addBinToPathHook/hook.sh b/pkgs/by-name/ad/addBinToPathHook/hook.sh
new file mode 100644
index 000000000000..08cd43bf2902
--- /dev/null
+++ b/pkgs/by-name/ad/addBinToPathHook/hook.sh
@@ -0,0 +1,12 @@
+# shellcheck shell=bash
+# This setup hook add $out/bin to the PATH environment variable.
+
+export PATH
+
+addBinToPath () {
+    # shellcheck disable=SC2154
+    PATH="$out/bin:$PATH"
+    export PATH
+}
+
+postHooks+=(addBinToPath)
diff --git a/pkgs/by-name/ad/addBinToPathHook/package.nix b/pkgs/by-name/ad/addBinToPathHook/package.nix
new file mode 100644
index 000000000000..adfb95e3919a
--- /dev/null
+++ b/pkgs/by-name/ad/addBinToPathHook/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "add-bin-to-path-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eeae5c1dece..a026195a8b7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -194,13 +194,6 @@ with pkgs;
     in
     recurseIntoAttrs arrayUtilitiesPackages;
 
-  addBinToPathHook = callPackage (
-    { makeSetupHook }:
-    makeSetupHook {
-      name = "add-bin-to-path-hook";
-    } ../build-support/setup-hooks/add-bin-to-path.sh
-  ) { };
-
   aider-chat-with-playwright = aider-chat.withOptional { withPlaywright = true; };
 
   aider-chat-with-browser = aider-chat.withOptional { withBrowser = true; };
