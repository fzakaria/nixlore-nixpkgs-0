From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] losslesscut: disable update check with dynamic substitutions
Date: Sun, 25 Oct 2026 13:36:33 +0000
Message-ID: <578801.patch.8964f75953cd@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/8964f75953cd91e95ebcd0002ec5a2b55e2a49a6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reimplement the goal of disable-update-check.patch with substitution.

disable-update-check.patch removes
the configuration option enableUpdateChecker,
which inherently means patching every lines of code touching it.

The substitution method keeps the configuration option but replaces
* Its default value: from `true` to `false`
* The configuration getter:
  always return false for key `'enableUpdateChecker'`.
* The UI: See below.

disable-update-check.patch removes the switch from the "Files > Settings" UI.

The substitution method keep the switch
but make it unchecked and non-interactive (grayed out).
---
 .../lo/losslesscut/disable-update-check.patch | 102 ------------------
 pkgs/by-name/lo/losslesscut/package.nix       |  22 +++-
 2 files changed, 20 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/lo/losslesscut/disable-update-check.patch

diff --git a/pkgs/by-name/lo/losslesscut/disable-update-check.patch b/pkgs/by-name/lo/losslesscut/disable-update-check.patch
deleted file mode 100644
index ed7d87ff1252..000000000000
--- a/pkgs/by-name/lo/losslesscut/disable-update-check.patch
+++ /dev/null
@@ -1,102 +0,0 @@
-diff --git i/src/common/types.ts w/src/common/types.ts
-index 1e6f8172..7e8e8b22 100644
---- i/src/common/types.ts
-+++ w/src/common/types.ts
-@@ -84,7 +84,6 @@ export interface Config {
-   captureFrameQuality: number,
-   captureFrameFileNameFormat: 'timestamp' | 'index',
-   enableNativeHevc: boolean,
--  enableUpdateCheck: boolean,
-   cleanupChoices: {
-     trashTmpFiles: boolean, askForCleanup: boolean, closeFile: boolean, cleanupAfterExport?: boolean | undefined,
-   },
-diff --git i/src/main/configStore.ts w/src/main/configStore.ts
-index 3a80d2aa..b95546a9 100644
---- i/src/main/configStore.ts
-+++ w/src/main/configStore.ts
-@@ -154,7 +154,6 @@ const defaults: Config = {
-   captureFrameQuality: 0.95,
-   captureFrameFileNameFormat: 'timestamp',
-   enableNativeHevc: true,
--  enableUpdateCheck: true,
-   cleanupChoices: {
-     trashTmpFiles: true, askForCleanup: true, closeFile: true, cleanupAfterExport: false,
-   },
-diff --git i/src/main/index.ts w/src/main/index.ts
-index 9144ddae..9b23f6ea 100644
---- i/src/main/index.ts
-+++ w/src/main/index.ts
-@@ -30,7 +30,6 @@ import HttpServer from './httpServer.js';
- import isDev from './isDev.js';
- import isStoreBuild from './isStoreBuild.js';
- import { getAboutPanelOptions } from './aboutPanel.js';
--import { checkNewVersion } from './updateChecker.js';
- import * as i18nCommon from './i18nCommon.js';
- import './i18n.js';
- import type { ApiActionRequest } from '../common/types.js';
-@@ -371,14 +370,6 @@ async function init() {
-     createWindow();
-     // will also updateMenu and set about panel options
-     await changeLanguage(language);
--
--    const enableUpdateCheck = configStore.get('enableUpdateCheck');
--
--    if (!hasDisabledNetworking() && enableUpdateCheck && !isStoreBuild) {
--      newVersion = await checkNewVersion();
--      // newVersion = '1.2.3';
--      if (newVersion) updateMenu();
--    }
-   } catch (err) {
-     logger.error('Failed to initialize', err);
-   }
-diff --git i/src/renderer/src/components/Settings.tsx w/src/renderer/src/components/Settings.tsx
-index b91b562e..36f779db 100644
---- i/src/renderer/src/components/Settings.tsx
-+++ w/src/renderer/src/components/Settings.tsx
-@@ -76,7 +76,7 @@ function Settings({
- }) {
-   const { t } = useTranslation();
- 
--  const { customOutDir, keyframeCut, toggleKeyframeCut, timecodeFormat, setTimecodeFormat, invertCutSegments, setInvertCutSegments, askBeforeClose, setAskBeforeClose, enableImportChapters, setEnableImportChapters, enableAskForFileOpenAction, setEnableAskForFileOpenAction, autoSaveProjectFile, setAutoSaveProjectFile, invertTimelineScroll, setInvertTimelineScroll, language, setLanguage, hideNotifications, setHideNotifications, hideOsNotifications, setHideOsNotifications, autoLoadTimecode, setAutoLoadTimecode, enableAutoHtml5ify, setEnableAutoHtml5ify, customFfPath, setCustomFfPath, storeProjectInWorkingDir, mouseWheelZoomModifierKey, setMouseWheelZoomModifierKey, mouseWheelFrameSeekModifierKey, setMouseWheelFrameSeekModifierKey, mouseWheelKeyframeSeekModifierKey, setMouseWheelKeyframeSeekModifierKey, segmentMouseModifierKey, setSegmentMouseModifierKey, captureFrameMethod, setCaptureFrameMethod, captureFrameQuality, setCaptureFrameQuality, captureFrameFileNameFormat, setCaptureFrameFileNameFormat, enableNativeHevc, setEnableNativeHevc, enableUpdateCheck, setEnableUpdateCheck, allowMultipleInstances, setAllowMultipleInstances, preferStrongColors, setPreferStrongColors, treatInputFileModifiedTimeAsStart, setTreatInputFileModifiedTimeAsStart, treatOutputFileModifiedTimeAsStart, setTreatOutputFileModifiedTimeAsStart, exportConfirmEnabled, toggleExportConfirmEnabled, storeWindowBounds, setStoreWindowBounds, reducedMotion, setReducedMotion, ffmpegHwaccel, setFfmpegHwaccel } = useUserSettings();
-+  const { customOutDir, keyframeCut, toggleKeyframeCut, timecodeFormat, setTimecodeFormat, invertCutSegments, setInvertCutSegments, askBeforeClose, setAskBeforeClose, enableImportChapters, setEnableImportChapters, enableAskForFileOpenAction, setEnableAskForFileOpenAction, autoSaveProjectFile, setAutoSaveProjectFile, invertTimelineScroll, setInvertTimelineScroll, language, setLanguage, hideNotifications, setHideNotifications, hideOsNotifications, setHideOsNotifications, autoLoadTimecode, setAutoLoadTimecode, enableAutoHtml5ify, setEnableAutoHtml5ify, customFfPath, setCustomFfPath, storeProjectInWorkingDir, mouseWheelZoomModifierKey, setMouseWheelZoomModifierKey, mouseWheelFrameSeekModifierKey, setMouseWheelFrameSeekModifierKey, mouseWheelKeyframeSeekModifierKey, setMouseWheelKeyframeSeekModifierKey, segmentMouseModifierKey, setSegmentMouseModifierKey, captureFrameMethod, setCaptureFrameMethod, captureFrameQuality, setCaptureFrameQuality, captureFrameFileNameFormat, setCaptureFrameFileNameFormat, enableNativeHevc, setEnableNativeHevc, allowMultipleInstances, setAllowMultipleInstances, preferStrongColors, setPreferStrongColors, treatInputFileModifiedTimeAsStart, setTreatInputFileModifiedTimeAsStart, treatOutputFileModifiedTimeAsStart, setTreatOutputFileModifiedTimeAsStart, exportConfirmEnabled, toggleExportConfirmEnabled, storeWindowBounds, setStoreWindowBounds, reducedMotion, setReducedMotion, ffmpegHwaccel, setFfmpegHwaccel } = useUserSettings();
- 
-   const onLangChange = useCallback<ChangeEventHandler<HTMLSelectElement>>((e) => {
-     const { value } = e.target;
-@@ -204,7 +204,7 @@ function Settings({
-           <Row>
-             <KeyCell>{t('Check for updates on startup?')}</KeyCell>
-             <td>
--              <Switch checked={enableUpdateCheck} onCheckedChange={setEnableUpdateCheck} />
-+              (always disabled in nixpkgs build)
-             </td>
-           </Row>
-         )}
-diff --git i/src/renderer/src/hooks/useUserSettingsRoot.ts w/src/renderer/src/hooks/useUserSettingsRoot.ts
-index 4f8b8e0a..e67b1cd0 100644
---- i/src/renderer/src/hooks/useUserSettingsRoot.ts
-+++ w/src/renderer/src/hooks/useUserSettingsRoot.ts
-@@ -166,8 +166,6 @@ export default function useUserSettingsRoot() {
-   useEffect(() => safeSetConfig({ captureFrameFileNameFormat }), [captureFrameFileNameFormat]);
-   const [enableNativeHevc, setEnableNativeHevc] = useState(safeGetConfigInitial('enableNativeHevc'));
-   useEffect(() => safeSetConfig({ enableNativeHevc }), [enableNativeHevc]);
--  const [enableUpdateCheck, setEnableUpdateCheck] = useState(safeGetConfigInitial('enableUpdateCheck'));
--  useEffect(() => safeSetConfig({ enableUpdateCheck }), [enableUpdateCheck]);
-   const [cleanupChoices, setCleanupChoices] = useState(safeGetConfigInitial('cleanupChoices'));
-   useEffect(() => safeSetConfig({ cleanupChoices }), [cleanupChoices]);
-   const [allowMultipleInstances, setAllowMultipleInstances] = useState(safeGetConfigInitial('allowMultipleInstances'));
-@@ -280,7 +278,6 @@ export default function useUserSettingsRoot() {
-     captureFrameQuality,
-     captureFrameFileNameFormat,
-     enableNativeHevc,
--    enableUpdateCheck,
-     cleanupChoices,
-     allowMultipleInstances,
-     darkMode,
-@@ -356,7 +353,6 @@ export default function useUserSettingsRoot() {
-     setCaptureFrameQuality,
-     setCaptureFrameFileNameFormat,
-     setEnableNativeHevc,
--    setEnableUpdateCheck,
-     setCleanupChoices,
-     setAllowMultipleInstances,
-     toggleDarkMode,
diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 9f84b16d4012..c443af753580 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -45,8 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Disable update check (both the configuration option and execution)
-    ./disable-update-check.patch
     # LosslessCut will retrieve a URL from mifi.no (the author's domain) and directly embed the HTML in the app.
     # This was previously used to show a Ukraine flag, which I don't have strong opinions on.
     # However, this effectively allows arbitrary code execution, which could be IP-gated. I can't allow that.
@@ -81,6 +79,26 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
+    # Disable update check by making enableUpdateCheck configuration always false
+    # * Changge the configuration access.
+    #   * Replace default value.
+    #   * Monkey patch the config getter (whose generic return type is `Config[T]`).
+    substituteInPlace src/main/configStore.ts \
+      --replace-fail "enableUpdateCheck: true," "enableUpdateCheck: false," \
+      --replace-fail \
+        "return store.get(key);" \
+        "return key === 'enableUpdateCheck' ? (false as Config[T]) : store.get(key);"
+    # * Change the "File > Settings" UI.
+    #   * Make the enableUpdateCheck switch non-interactive and keep it unchecked.
+    #   * Change the label to inform users about the option being disabled in Nixpkgs.
+    substituteInPlace src/renderer/src/components/Settings.tsx \
+      --replace-fail \
+        "<KeyCell>{t('Check for updates on startup?')}</KeyCell>" \
+        "<KeyCell>{t('Check for updates on startup? (disabled in Nixpkgs)')}</KeyCell>" \
+      --replace-fail \
+        "<Switch checked={enableUpdateCheck} onCheckedChange={setEnableUpdateCheck} />" \
+        "<Switch checked={false} disabled />"
+
     # Hard-code app.isPackaged as true
     for f in src/main/ffmpeg.ts src/main/i18nCommon.ts src/main/logger.ts; do
       substituteInPlace "$f" \
