From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] electron-source: fix build
Date: Fri, 09 Oct 2026 08:28:08 +0000
Message-ID: <572052.patch.46cf3a336ce0@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/46cf3a336ce0b78976dfe16369fce793fbec4d10
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has updated to yarn 4.18, making yarnPatch obsolete.
See: https://github.com/electron/electron/commit/e74f11ae98a220ccc2c8eee6fda2f98ead0ea786

(cherry picked from commit 5cc5fb3cb4c18c976ebf101ae03529d3c73c9277)
---
 pkgs/development/tools/electron/common.nix    | 14 -------------
 pkgs/development/tools/electron/update.py     |  4 +---
 .../tools/electron/yarn-4.14-support.patch    | 20 -------------------
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/tools/electron/yarn-4.14-support.patch

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 5b72914afc4c..b81bf1e36318 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -25,10 +25,6 @@
 let
   gclientDeps = gclient2nix.importGclientDeps info.deps;
   yarn-berry = yarn-berry_4;
-
-  # Only apply to old versions after upstream updates to Yarn 4.14
-  # https://github.com/electron/electron/blob/main/package.json#L148
-  yarnPatch = ./yarn-4.14-support.patch;
 in
 
 ((chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
@@ -76,7 +72,6 @@ in
       null;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     src = gclientDeps."src/electron".path;
-    patches = [ yarnPatch ];
     hash = info.electron_yarn_data.hash;
     missingHashes =
       if (info.electron_yarn_data ? "missing_hashes") then
@@ -158,16 +153,7 @@ in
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
index 83f2ea787d04..81e7ed9fa005 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -118,11 +118,9 @@ def get_chromium_gn_source(chromium_tag: str) -> dict:
 def get_electron_yarn_data(electron_tag: str) -> dict:
     print(f"yarn-berry-fetcher prefetch", file=sys.stderr)
     with tempfile.TemporaryDirectory() as tmp_dir:
-        print(f"Patching yarn.lock for yarn 4.14 support", file=sys.stderr)
         yarn_lock_file=get_electron_file(electron_tag, "yarn.lock")
-        patched_yarn_lock_file=yarn_lock_file.replace('version: 8', 'version: 9', count=1)
         with open(tmp_dir + "/yarn.lock", "w") as f:
-            f.write(patched_yarn_lock_file)
+            f.write(yarn_lock_file)
         missing_hashes_str = (
             subprocess.check_output(
                 ["yarn-berry-fetcher", "missing-hashes", tmp_dir + "/yarn.lock"]
diff --git a/pkgs/development/tools/electron/yarn-4.14-support.patch b/pkgs/development/tools/electron/yarn-4.14-support.patch
deleted file mode 100644
index 1bf5818747e2..000000000000
--- a/pkgs/development/tools/electron/yarn-4.14-support.patch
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
-+  version: 9
-   cacheKey: 10c0
- 
