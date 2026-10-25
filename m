From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] losslesscut: convert undev.patch to dynamic substitutions
Date: Sun, 25 Oct 2026 13:36:32 +0000
Message-ID: <578801.patch.6bdfce5e8492@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/6bdfce5e8492fda3728ce05bca465700528d9859
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 39 +++++++++++++++++--
 pkgs/by-name/lo/losslesscut/undev.patch | 51 -------------------------
 2 files changed, 36 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/lo/losslesscut/undev.patch

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 1834dbf19909..9f84b16d4012 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -45,8 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # fixes a few things that try to guess whether it's a dev build
-    ./undev.patch
+    # Disable update check (both the configuration option and execution)
     ./disable-update-check.patch
     # LosslessCut will retrieve a URL from mifi.no (the author's domain) and directly embed the HTML in the app.
     # This was previously used to show a Ukraine flag, which I don't have strong opinions on.
@@ -56,11 +55,45 @@ stdenv.mkDerivation (finalAttrs: {
     ./stub-load-mifi.patch
   ];
 
+  prePatch = ''
+    # Catch unreplaced files
+    catchUnreplacedFiles() {
+      local pattern="$1"
+      shift
+      local -i status=0
+      local unreplacedFiles
+      unreplacedFiles=$(grep -r -l "$pattern" "$@") || status="$?"
+      case $status in
+      0)
+        echo "ERROR: Found unreplaced $pattern in files:" >&2
+        printf '%s\n' "$unreplacedFiles" >&2
+        return 1
+        ;;
+      1)
+        # No unmatched file found. Good.
+        ;;
+      *)
+        # Grep failed
+        return "$status"
+        ;;
+      esac
+    }
+  '';
+
   postPatch = ''
+    # Hard-code app.isPackaged as true
+    for f in src/main/ffmpeg.ts src/main/i18nCommon.ts src/main/logger.ts; do
+      substituteInPlace "$f" \
+        --replace-fail app.isPackaged "true"
+    done
+    catchUnreplacedFiles app.isPackaged --include="*.ts" --include="*.tsx" src
+
+    # Hard-code resources path
     for f in src/main/ffmpeg.ts src/main/i18nCommon.ts; do
       substituteInPlace "$f" \
-        --subst-var-by losslesscut_resources_path $out/share/losslesscut
+        --replace-fail process.resourcesPath "'$out/share/losslesscut/'"
     done
+    catchUnreplacedFiles process.resourcesPath --include="*.ts" --include="*.tsx" src
   '';
 
   env = {
diff --git a/pkgs/by-name/lo/losslesscut/undev.patch b/pkgs/by-name/lo/losslesscut/undev.patch
deleted file mode 100644
index 9d72cf27df10..000000000000
--- a/pkgs/by-name/lo/losslesscut/undev.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff --git i/src/main/ffmpeg.ts w/src/main/ffmpeg.ts
-index 3e2e71c9..11da9721 100644
---- i/src/main/ffmpeg.ts
-+++ w/src/main/ffmpeg.ts
-@@ -50,8 +50,8 @@ function getFfPath(cmd: string) {
- 
-   if (customFfPath) return join(customFfPath, exeName);
- 
--  if (app.isPackaged) {
--    return join(process.resourcesPath, exeName);
-+  if (app.isPackaged || true) {
-+    return join('@losslesscut_resources_path@', exeName);
-   }
- 
-   // local dev
-@@ -110,8 +110,6 @@ function getExecaOptions<T extends ExecaOptions>({ env, cancelSignal, ...rest }:
-     ...rest,
-     env: {
-       ...env,
--      // https://github.com/mifi/lossless-cut/issues/1143#issuecomment-1500883489
--      ...(isLinux && !isDev && !customFfPath && { LD_LIBRARY_PATH: process.resourcesPath }),
-     },
-   };
-   return execaOptions as T;
-diff --git i/src/main/i18nCommon.ts w/src/main/i18nCommon.ts
-index 431eb396..2c96a93f 100644
---- i/src/main/i18nCommon.ts
-+++ w/src/main/i18nCommon.ts
-@@ -16,8 +16,7 @@ export function setCustomLocalesPath(p: string) {
- 
- function getLangPath(subPath: string) {
-   if (customLocalesPath != null) return join(customLocalesPath, subPath);
--  if (app.isPackaged) return join(process.resourcesPath, 'locales', subPath);
--  return join('locales', subPath);
-+  return join('@losslesscut_resources_path@', 'locales', subPath);
- }
- 
- export const fallbackLng = 'en';
-diff --git i/src/main/logger.ts w/src/main/logger.ts
-index 80355d78..2536d83d 100644
---- i/src/main/logger.ts
-+++ w/src/main/logger.ts
-@@ -28,7 +28,7 @@ const createLogger = () => winston.createLogger({
-   ),
- });
- 
--const logDirPath = app.isPackaged ? app.getPath('userData') : '.';
-+const logDirPath = app.getPath('userData');
- export const logFilePath = join(logDirPath, 'app.log');
- 
- const logger = createLogger();
