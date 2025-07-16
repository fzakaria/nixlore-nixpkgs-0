From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] writableTmpDirAsHomeHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:45 +0000
Message-ID: <425903.patch.595e6aae29ed@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/595e6aae29ed3744d741a0ab3e7ad63a2e6cc77b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/writable-tmpdir-as-home.sh         | 14 --------------
 pkgs/by-name/wr/writableTmpDirAsHomeHook/hook.sh   | 14 ++++++++++++++
 .../wr/writableTmpDirAsHomeHook/package.nix        |  1 +
 pkgs/top-level/all-packages.nix                    |  7 -------
 4 files changed, 15 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
 create mode 100644 pkgs/by-name/wr/writableTmpDirAsHomeHook/hook.sh
 create mode 100644 pkgs/by-name/wr/writableTmpDirAsHomeHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
deleted file mode 100644
index 033ed7560a2a..000000000000
--- a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-# shellcheck shell=bash
-# This setup hook set the HOME environment variable to a writable directory.
-
-export HOME
-
-writableTmpDirAsHome () {
-    if [ ! -w "$HOME" ]; then
-        HOME="$NIX_BUILD_TOP/.home"
-        mkdir -p "$HOME"
-        export HOME
-    fi
-}
-
-postHooks+=(writableTmpDirAsHome)
diff --git a/pkgs/by-name/wr/writableTmpDirAsHomeHook/hook.sh b/pkgs/by-name/wr/writableTmpDirAsHomeHook/hook.sh
new file mode 100644
index 000000000000..033ed7560a2a
--- /dev/null
+++ b/pkgs/by-name/wr/writableTmpDirAsHomeHook/hook.sh
@@ -0,0 +1,14 @@
+# shellcheck shell=bash
+# This setup hook set the HOME environment variable to a writable directory.
+
+export HOME
+
+writableTmpDirAsHome () {
+    if [ ! -w "$HOME" ]; then
+        HOME="$NIX_BUILD_TOP/.home"
+        mkdir -p "$HOME"
+        export HOME
+    fi
+}
+
+postHooks+=(writableTmpDirAsHome)
diff --git a/pkgs/by-name/wr/writableTmpDirAsHomeHook/package.nix b/pkgs/by-name/wr/writableTmpDirAsHomeHook/package.nix
new file mode 100644
index 000000000000..a76b29ef6985
--- /dev/null
+++ b/pkgs/by-name/wr/writableTmpDirAsHomeHook/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "writable-tmpdir-as-home-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed730b843a96..aa0266eb60bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -818,13 +818,6 @@ with pkgs;
     name = "separate-debug-info-hook";
   } ../build-support/setup-hooks/separate-debug-info.sh;
 
-  writableTmpDirAsHomeHook = callPackage (
-    { makeSetupHook }:
-    makeSetupHook {
-      name = "writable-tmpdir-as-home-hook";
-    } ../build-support/setup-hooks/writable-tmpdir-as-home.sh
-  ) { };
-
   useOldCXXAbi = makeSetupHook {
     name = "use-old-cxx-abi-hook";
   } ../build-support/setup-hooks/use-old-cxx-abi.sh;
