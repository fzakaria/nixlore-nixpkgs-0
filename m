From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] keepBuildTree: move to by-name
Date: Wed, 16 Jul 2025 20:24:39 +0000
Message-ID: <425903.patch.bc49825d7276@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/bc49825d727625684558e5382074f4d49c26ce2d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/keep-build-tree.sh | 6 ------
 pkgs/by-name/ke/keepBuildTree/hook.sh             | 6 ++++++
 pkgs/by-name/ke/keepBuildTree/package.nix         | 1 +
 pkgs/top-level/all-packages.nix                   | 4 ----
 4 files changed, 7 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/keep-build-tree.sh
 create mode 100644 pkgs/by-name/ke/keepBuildTree/hook.sh
 create mode 100644 pkgs/by-name/ke/keepBuildTree/package.nix

diff --git a/pkgs/build-support/setup-hooks/keep-build-tree.sh b/pkgs/build-support/setup-hooks/keep-build-tree.sh
deleted file mode 100644
index 653149bdf26f..000000000000
--- a/pkgs/build-support/setup-hooks/keep-build-tree.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-appendToVar prePhases moveBuildDir
-
-moveBuildDir() {
-    mkdir -p $out/.build
-    cd $out/.build
-}
diff --git a/pkgs/by-name/ke/keepBuildTree/hook.sh b/pkgs/by-name/ke/keepBuildTree/hook.sh
new file mode 100644
index 000000000000..653149bdf26f
--- /dev/null
+++ b/pkgs/by-name/ke/keepBuildTree/hook.sh
@@ -0,0 +1,6 @@
+appendToVar prePhases moveBuildDir
+
+moveBuildDir() {
+    mkdir -p $out/.build
+    cd $out/.build
+}
diff --git a/pkgs/by-name/ke/keepBuildTree/package.nix b/pkgs/by-name/ke/keepBuildTree/package.nix
new file mode 100644
index 000000000000..2e602fa44a7e
--- /dev/null
+++ b/pkgs/by-name/ke/keepBuildTree/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "keep-build-tree-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e65b3f58777..602cdc790796 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -796,10 +796,6 @@ with pkgs;
 
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
-  keepBuildTree = makeSetupHook {
-    name = "keep-build-tree-hook";
-  } ../build-support/setup-hooks/keep-build-tree.sh;
-
   moveBuildTree = makeSetupHook {
     name = "move-build-tree-hook";
   } ../build-support/setup-hooks/move-build-tree.sh;
