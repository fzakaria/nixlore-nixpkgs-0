From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] moveBuildTree: move to by-name
Date: Wed, 16 Jul 2025 20:24:40 +0000
Message-ID: <425903.patch.0ce4fff08513@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/0ce4fff08513cb6f25ff72fcf0e44f093e96ddc8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/move-build-tree.sh | 12 ------------
 pkgs/by-name/mo/moveBuildTree/hook.sh             | 12 ++++++++++++
 pkgs/by-name/mo/moveBuildTree/package.nix         |  1 +
 pkgs/top-level/all-packages.nix                   |  4 ----
 4 files changed, 13 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/move-build-tree.sh
 create mode 100644 pkgs/by-name/mo/moveBuildTree/hook.sh
 create mode 100644 pkgs/by-name/mo/moveBuildTree/package.nix

diff --git a/pkgs/build-support/setup-hooks/move-build-tree.sh b/pkgs/build-support/setup-hooks/move-build-tree.sh
deleted file mode 100644
index 29495e1d9f29..000000000000
--- a/pkgs/build-support/setup-hooks/move-build-tree.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-appendToVar prePhases moveBuildDir
-
-moveBuildDir() {
-    mkdir -p $out/.build
-    cd $out/.build
-}
-
-appendToVar postPhases removeBuildDir
-
-removeBuildDir() {
-    rm -rf $out/.build
-}
diff --git a/pkgs/by-name/mo/moveBuildTree/hook.sh b/pkgs/by-name/mo/moveBuildTree/hook.sh
new file mode 100644
index 000000000000..29495e1d9f29
--- /dev/null
+++ b/pkgs/by-name/mo/moveBuildTree/hook.sh
@@ -0,0 +1,12 @@
+appendToVar prePhases moveBuildDir
+
+moveBuildDir() {
+    mkdir -p $out/.build
+    cd $out/.build
+}
+
+appendToVar postPhases removeBuildDir
+
+removeBuildDir() {
+    rm -rf $out/.build
+}
diff --git a/pkgs/by-name/mo/moveBuildTree/package.nix b/pkgs/by-name/mo/moveBuildTree/package.nix
new file mode 100644
index 000000000000..163832a62b16
--- /dev/null
+++ b/pkgs/by-name/mo/moveBuildTree/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "move-build-tree-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 602cdc790796..a6c9bf6570ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -796,10 +796,6 @@ with pkgs;
 
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
-  moveBuildTree = makeSetupHook {
-    name = "move-build-tree-hook";
-  } ../build-support/setup-hooks/move-build-tree.sh;
-
   enableGCOVInstrumentation = makeSetupHook {
     name = "enable-gcov-instrumentation-hook";
   } ../build-support/setup-hooks/enable-coverage-instrumentation.sh;
