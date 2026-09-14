From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/43] electron-source: fix build
Date: Mon, 14 Sep 2026 14:35:40 +0000
Message-ID: <563238.patch.5cc5fb3cb4c1@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/5cc5fb3cb4c18c976ebf101ae03529d3c73c9277
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has updated to yarn 4.18, making yarnPatch obsolete.
See: https://github.com/electron/electron/commit/e74f11ae98a220ccc2c8eee6fda2f98ead0ea786
---
 pkgs/development/tools/electron/common.nix    | 21 -------------------
 pkgs/development/tools/electron/update.py     |  4 +---
 .../development/tools/electron/yarn-fix.patch | 20 ------------------
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/tools/electron/yarn-fix.patch

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 99946bc1901a..2605a5484ebf 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -26,17 +26,6 @@
 let
   gclientDeps = gclient2nix.importGclientDeps info.deps;
   yarn-berry = yarn-berry_4;
-
-  # Only apply to old versions after upstream updates to Yarn 4.15
-  # https://github.com/electron/electron/blob/main/package.json#L152
-  yarnPatch = substitute {
-    src = ./yarn-fix.patch;
-    substitutions = [
-      "--replace-fail"
-      "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-      yarn-berry_4.lockfileVersion
-    ];
-  };
 in
 
 ((chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
@@ -84,7 +73,6 @@ in
       null;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     src = gclientDeps."src/electron".path;
-    patches = [ yarnPatch ];
     hash = info.electron_yarn_data.hash;
     missingHashes =
       if (info.electron_yarn_data ? "missing_hashes") then
@@ -167,16 +155,7 @@ in
     #endif  // GPU_WEBGPU_DAWN_COMMIT_HASH_H_
     EOF
     (
-      PATH=$PATH:${
-        lib.makeBinPath (
-          with pkgsBuildHost;
-          [
-            git
-          ]
-        )
-      }
       cd electron
-      git apply ${yarnPatch}
       YARN_ENABLE_SCRIPTS=0 yarnBerryConfigHook
     )
     (
diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 9f8d3cadae36..6a2f39f1cbe9 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -118,11 +118,9 @@ def get_chromium_gn_source(chromium_tag: str) -> dict:
 def get_electron_yarn_data(electron_tag: str) -> dict:
     print(f"yarn-berry-fetcher prefetch", file=sys.stderr)
     with tempfile.TemporaryDirectory() as tmp_dir:
-        print(f"Patching yarn.lock for yarn 4.18 support", file=sys.stderr)
         yarn_lock_file=get_electron_file(electron_tag, "yarn.lock")
-        patched_yarn_lock_file=yarn_lock_file.replace('version: 8', 'version: 10', count=1)
         with open(tmp_dir + "/yarn.lock", "w") as f:
-            f.write(patched_yarn_lock_file)
+            f.write(yarn_lock_file)
         missing_hashes_str = (
             subprocess.check_output(
                 ["yarn-berry-fetcher", "missing-hashes", tmp_dir + "/yarn.lock"]
diff --git a/pkgs/development/tools/electron/yarn-fix.patch b/pkgs/development/tools/electron/yarn-fix.patch
deleted file mode 100644
index 2fa9032d3a0c..000000000000
--- a/pkgs/development/tools/electron/yarn-fix.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/.yarnrc.yml b/.yarnrc.yml
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -12,5 +12,3 @@ npmPreapprovedPackages:
- httpProxy: "${HTTP_PROXY:-}"
- 
- httpsProxy: "${HTTPS_PROXY:-}"
--
--yarnPath: .yarn/releases/yarn-4.12.0.cjs
-diff --git a/yarn.lock b/yarn.lock
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,6 +2,6 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
-   cacheKey: 10c0
- 
