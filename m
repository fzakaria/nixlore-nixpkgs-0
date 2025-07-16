From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] setupDebugInfoDirs: move to by-name
Date: Wed, 16 Jul 2025 20:24:44 +0000
Message-ID: <425903.patch.659ee7580792@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/659ee75807928b214a008ca4e9b84e3c9b0f1795
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh | 5 -----
 pkgs/by-name/se/setupDebugInfoDirs/hook.sh              | 5 +++++
 pkgs/by-name/se/setupDebugInfoDirs/package.nix          | 1 +
 pkgs/top-level/all-packages.nix                         | 4 ----
 4 files changed, 6 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
 create mode 100644 pkgs/by-name/se/setupDebugInfoDirs/hook.sh
 create mode 100644 pkgs/by-name/se/setupDebugInfoDirs/package.nix

diff --git a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
deleted file mode 100644
index 96bf48cf123a..000000000000
--- a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-setupDebugInfoDirs () {
-    addToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
-}
-
-addEnvHooks "$targetOffset" setupDebugInfoDirs
diff --git a/pkgs/by-name/se/setupDebugInfoDirs/hook.sh b/pkgs/by-name/se/setupDebugInfoDirs/hook.sh
new file mode 100644
index 000000000000..96bf48cf123a
--- /dev/null
+++ b/pkgs/by-name/se/setupDebugInfoDirs/hook.sh
@@ -0,0 +1,5 @@
+setupDebugInfoDirs () {
+    addToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
+}
+
+addEnvHooks "$targetOffset" setupDebugInfoDirs
diff --git a/pkgs/by-name/se/setupDebugInfoDirs/package.nix b/pkgs/by-name/se/setupDebugInfoDirs/package.nix
new file mode 100644
index 000000000000..24079113a9de
--- /dev/null
+++ b/pkgs/by-name/se/setupDebugInfoDirs/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "setup-debug-info-dirs-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cee2a9ac21f6..ed730b843a96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -818,10 +818,6 @@ with pkgs;
     name = "separate-debug-info-hook";
   } ../build-support/setup-hooks/separate-debug-info.sh;
 
-  setupDebugInfoDirs = makeSetupHook {
-    name = "setup-debug-info-dirs-hook";
-  } ../build-support/setup-hooks/setup-debug-info-dirs.sh;
-
   writableTmpDirAsHomeHook = callPackage (
     { makeSetupHook }:
     makeSetupHook {
