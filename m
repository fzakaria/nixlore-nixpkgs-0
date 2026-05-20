From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antigravity: rename to antigravity-ide
Date: Wed, 20 May 2026 07:49:40 +0000
Message-ID: <522168.patch.9e3794090106@nixpkgs.nixlore.dev>
In-Reply-To: <522168@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168/commits/9e37940901066ce65b23e2973a7be2c2f16cd8ba
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  |  3 -
 .../an/antigravity-ide/information.json       | 22 ++++++
 pkgs/by-name/an/antigravity-ide/package.nix   | 77 +++++++++++++++++++
 pkgs/by-name/an/antigravity-ide/update.js     | 44 +++++++++++
 pkgs/by-name/an/antigravity/information.json  | 18 -----
 pkgs/by-name/an/antigravity/package.nix       | 76 ------------------
 pkgs/by-name/an/antigravity/update.js         | 43 -----------
 pkgs/top-level/aliases.nix                    |  3 +
 pkgs/top-level/all-packages.nix               |  4 +-
 9 files changed, 148 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/an/antigravity-ide/information.json
 create mode 100644 pkgs/by-name/an/antigravity-ide/package.nix
 create mode 100755 pkgs/by-name/an/antigravity-ide/update.js
 delete mode 100644 pkgs/by-name/an/antigravity/information.json
 delete mode 100644 pkgs/by-name/an/antigravity/package.nix
 delete mode 100755 pkgs/by-name/an/antigravity/update.js

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a6e6cfaa0fe7..78c0cb0b3d73 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -181,9 +181,6 @@ stdenv.mkDerivation (
       buildFHSEnv customizedArgs;
   in
   {
-    strictDeps = true;
-    __structuredAttrs = true;
-
     inherit
       pname
       version
diff --git a/pkgs/by-name/an/antigravity-ide/information.json b/pkgs/by-name/an/antigravity-ide/information.json
new file mode 100644
index 000000000000..3d9f7ce73644
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-ide/information.json
@@ -0,0 +1,22 @@
+{
+  "version": "2.0.3",
+  "vscodeVersion": "1.107.0",
+  "sources": {
+    "x86_64-linux": {
+      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/2.0.3-6242596486512640/linux-x64/Antigravity%20IDE.tar.gz",
+      "sha256": "00b5fd709fef02c9f81ab4edd77e8d5baf8b85842cc654fa016d7d0492cde803"
+    },
+    "aarch64-linux": {
+      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/2.0.3-6242596486512640/linux-arm/Antigravity%20IDE.tar.gz",
+      "sha256": "8ba7073c71f43c625fbfb95bd0b0c5c7d854974d5b4cc90f6e0fff4a109259ba"
+    },
+    "x86_64-darwin": {
+      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/2.0.3-6242596486512640/darwin-x64/Antigravity%20IDE.zip",
+      "sha256": "b9eb6c80ffd970a852d798592fa1b938493f9f9a3fd1778632e0386649a72ada"
+    },
+    "aarch64-darwin": {
+      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/2.0.3-6242596486512640/darwin-arm/Antigravity%20IDE.zip",
+      "sha256": "b0504a817adb1f7485751db4ac53f910262b7facd8edcb091b0c81596a74e7dc"
+    }
+  }
+}
diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
new file mode 100644
index 000000000000..e9a3670ad258
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-ide/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  buildVscode,
+  fetchurl,
+  writeShellScript,
+  coreutils,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+  information = (lib.importJSON ./information.json);
+  source =
+    information.sources."${hostPlatform.system}"
+      or (throw "antigravity-ide: unsupported system ${hostPlatform.system}");
+in
+buildVscode {
+  inherit commandLineArgs useVSCodeRipgrep;
+  inherit (information) version vscodeVersion;
+  pname = "antigravity-ide";
+
+  executableName = "antigravity-ide";
+  longName = "Antigravity IDE";
+  shortName = "Antigravity IDE";
+  libraryName = "antigravity-ide";
+  iconName = "antigravity-ide";
+
+  src = fetchurl { inherit (source) url sha256; };
+
+  sourceRoot = if hostPlatform.isDarwin then "Antigravity IDE.app" else "Antigravity IDE";
+
+  tests = { };
+  updateScript = ./update.js;
+
+  # When running inside an FHS environment, try linking Google Chrome or Chromium
+  # to the hardcoded Playwright search path: /opt/google/chrome/chrome
+  customizeFHSEnv =
+    args:
+    args
+    // {
+      extraBwrapArgs = (args.extraBwrapArgs or [ ]) ++ [ "--tmpfs /opt/google/chrome" ];
+      extraBuildCommands = (args.extraBuildCommands or "") + ''
+        mkdir -p "$out/opt/google/chrome"
+      '';
+      runScript = writeShellScript "antigravity-ide-wrapper" ''
+        for candidate in google-chrome-stable google-chrome chromium-browser chromium; do
+          if target=$(command -v "$candidate"); then
+            ${coreutils}/bin/ln -sf "$target" /opt/google/chrome/chrome
+            break
+          fi
+        done
+        exec ${args.runScript} "$@"
+      '';
+    };
+
+  meta = {
+    mainProgram = "antigravity-ide";
+    description = "Agentic development platform, evolving the IDE into the agent-first era";
+    homepage = "https://antigravity.google/product/antigravity-ide";
+    downloadPage = "https://antigravity.google/download#antigravity-ide";
+    changelog = "https://antigravity.google/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      Zaczero
+      schembriaiden
+    ];
+  };
+}
diff --git a/pkgs/by-name/an/antigravity-ide/update.js b/pkgs/by-name/an/antigravity-ide/update.js
new file mode 100755
index 000000000000..e91132026d11
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-ide/update.js
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix
+/*
+#!nix shell --ignore-environment .#cacert .#nodejs --command node
+*/
+// @ts-check
+import assert from "node:assert/strict";
+import * as fs from "node:fs";
+import * as path from "node:path";
+/**
+ * @typedef {object} UpdateInfo
+ * @property {number} timestamp Unix timestamp in seconds, example: 1763468493
+ * @property {string} productVersion VSCode OSS version, example: "1.104.0"
+ * @property {string} sha256hash SHA256 hash of the download file, example: "8eb01462dc4f26aba45be4992bda0b145d1ec210c63a6272578af27e59f23bef"
+ * @property {string} url Download URL, example: "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.11.2-6251250307170304/linux-arm/Antigravity.tar.gz", "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.11.2-6251250307170304/darwin-x64/Antigravity.zip"
+ */
+/** @typedef {"x86_64-linux" | "aarch64-linux" | "aarch64-darwin"} Platform */
+/** @typedef {{ version: string; vscodeVersion: string; sources: Record<Platform, { url: string; sha256: string; }> }} Information */
+
+let version = "";
+let vscodeVersion = "";
+async function getLatestInformation(/** @type {"linux-x64" | "linux-arm64" | "darwin-arm64"} */ targetSystem) {
+  /** @type {UpdateInfo} */
+  const latestInfo = await (await fetch(`https://antigravity-ide-auto-updater-974169037036.us-central1.run.app/api/update/${targetSystem}/stable/latest`)).json();
+  const newVersion = /\/antigravity\/stable\/([\d.]+)-[\d]+/.exec(latestInfo.url)?.[1] ?? ""; // Current API lack version field now, we need to parse it from the URL temporarily.
+  assert(newVersion !== "", `Could not parse Antigravity IDE version from ${latestInfo.url}`);
+  assert(version === '' || version === newVersion, `Version mismatch: ${version}(linux-x64) != ${newVersion}(${targetSystem})`);
+  version = newVersion;
+  assert(vscodeVersion === '' || vscodeVersion === latestInfo.productVersion, `VSCode version mismatch: ${vscodeVersion}(linux-x64) != ${latestInfo.productVersion}(${targetSystem})`);
+  vscodeVersion = latestInfo.productVersion;
+  return {
+    url: latestInfo.url.replaceAll(" ", "%20"),
+    sha256: latestInfo.sha256hash,
+  };
+}
+/** @type {Information['sources']} */
+const sources = {
+  "x86_64-linux": await getLatestInformation("linux-x64"),
+  "aarch64-linux": await getLatestInformation("linux-arm64"),
+  "aarch64-darwin": await getLatestInformation("darwin-arm64"),
+};
+/** @type {Information} */
+const information = { version, vscodeVersion, sources };
+fs.writeFileSync(path.join(import.meta.dirname, "./information.json"), JSON.stringify(information, null, 2) + "\n", "utf-8");
+console.log(`[update] Updating Antigravity IDE complete, version: ${version}, vscodeVersion: ${vscodeVersion}`);
diff --git a/pkgs/by-name/an/antigravity/information.json b/pkgs/by-name/an/antigravity/information.json
deleted file mode 100644
index 2073ecc8798e..000000000000
--- a/pkgs/by-name/an/antigravity/information.json
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  "version": "1.23.2",
-  "vscodeVersion": "1.107.0",
-  "sources": {
-    "x86_64-linux": {
-      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.23.2-4781536860569600/linux-x64/Antigravity.tar.gz",
-      "sha256": "5232a4048ff4fa15685d9a981ba4fba573e297f3efc9b76f638e794baf775725"
-    },
-    "aarch64-linux": {
-      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.23.2-4781536860569600/linux-arm/Antigravity.tar.gz",
-      "sha256": "64d11085f17edc691adbe8952d59887f257d58448705dc2a19dfa23890d36df1"
-    },
-    "aarch64-darwin": {
-      "url": "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.23.2-4781536860569600/darwin-arm/Antigravity.zip",
-      "sha256": "4a8a90feed7078dae30d1dbcb268a0497c103ba76df7012a4467587aa7cffdf8"
-    }
-  }
-}
diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
deleted file mode 100644
index 165e5a2c4889..000000000000
--- a/pkgs/by-name/an/antigravity/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildVscode,
-  fetchurl,
-  writeShellScript,
-  coreutils,
-  commandLineArgs ? "",
-  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
-}:
-
-let
-  inherit (stdenv) hostPlatform;
-  information = (lib.importJSON ./information.json);
-  source =
-    information.sources."${hostPlatform.system}"
-      or (throw "antigravity: unsupported system ${hostPlatform.system}");
-in
-buildVscode {
-  inherit commandLineArgs useVSCodeRipgrep;
-  inherit (information) version vscodeVersion;
-  pname = "antigravity";
-
-  executableName = "antigravity";
-  longName = "Antigravity";
-  shortName = "Antigravity";
-  libraryName = "antigravity";
-  iconName = "antigravity";
-
-  src = fetchurl { inherit (source) url sha256; };
-
-  sourceRoot = if hostPlatform.isDarwin then "Antigravity.app" else "Antigravity";
-
-  tests = { };
-  updateScript = ./update.js;
-
-  # When running inside an FHS environment, try linking Google Chrome or Chromium
-  # to the hardcoded Playwright search path: /opt/google/chrome/chrome
-  customizeFHSEnv =
-    args:
-    args
-    // {
-      extraBwrapArgs = (args.extraBwrapArgs or [ ]) ++ [ "--tmpfs /opt/google/chrome" ];
-      extraBuildCommands = (args.extraBuildCommands or "") + ''
-        mkdir -p "$out/opt/google/chrome"
-      '';
-      runScript = writeShellScript "antigravity-wrapper" ''
-        for candidate in google-chrome-stable google-chrome chromium-browser chromium; do
-          if target=$(command -v "$candidate"); then
-            ${coreutils}/bin/ln -sf "$target" /opt/google/chrome/chrome
-            break
-          fi
-        done
-        exec ${args.runScript} "$@"
-      '';
-    };
-
-  meta = {
-    mainProgram = "antigravity";
-    description = "Agentic development platform, evolving the IDE into the agent-first era";
-    homepage = "https://antigravity.google";
-    downloadPage = "https://antigravity.google/download";
-    changelog = "https://antigravity.google/changelog";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    maintainers = with lib.maintainers; [
-      xiaoxiangmoe
-      Zaczero
-    ];
-  };
-}
diff --git a/pkgs/by-name/an/antigravity/update.js b/pkgs/by-name/an/antigravity/update.js
deleted file mode 100755
index 38eb4cf7a444..000000000000
--- a/pkgs/by-name/an/antigravity/update.js
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/usr/bin/env nix
-/*
-#!nix shell --ignore-environment .#cacert .#nodejs --command node
-*/
-// @ts-check
-import assert from "node:assert/strict";
-import * as fs from "node:fs";
-import * as path from "node:path";
-/**
- * @typedef {object} UpdateInfo
- * @property {number} timestamp Unix timestamp in seconds, example: 1763468493
- * @property {string} productVersion VSCode OSS version, example: "1.104.0"
- * @property {string} sha256hash SHA256 hash of the download file, example: "8eb01462dc4f26aba45be4992bda0b145d1ec210c63a6272578af27e59f23bef"
- * @property {string} url Download URL, example: "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.11.2-6251250307170304/linux-arm/Antigravity.tar.gz", "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.11.2-6251250307170304/darwin-x64/Antigravity.zip"
- */
-/** @typedef {"x86_64-linux" | "aarch64-linux" | "aarch64-darwin"} Platform */
-/** @typedef {{ version: string; vscodeVersion: string; sources: Record<Platform, { url: string; sha256: string; }> }} Information */
-
-let version = "";
-let vscodeVersion = "";
-async function getLatestInformation(/** @type {"linux-x64" | "linux-arm64" | "darwin-arm64"} */ targetSystem) {
-  /** @type {UpdateInfo} */
-  const latestInfo = await (await fetch(`https://antigravity-auto-updater-974169037036.us-central1.run.app/api/update/${targetSystem}/stable/latest`)).json();
-  const newVersion = /\/antigravity\/stable\/([\d.]+)-[\d]+/.exec(latestInfo.url)?.[1] ?? ""; // Current API lack version field now, we need to parse it from the URL temporarily.
-  assert(version === '' || version === newVersion, `Version mismatch: ${version}(linux-x64) != ${newVersion}(${targetSystem})`);
-  version = newVersion;
-  assert(vscodeVersion === '' || vscodeVersion === latestInfo.productVersion, `VSCode version mismatch: ${vscodeVersion}(linux-x64) != ${latestInfo.productVersion}(${targetSystem})`);
-  vscodeVersion = latestInfo.productVersion;
-  return {
-    url: latestInfo.url,
-    sha256: latestInfo.sha256hash,
-  };
-}
-/** @type {Information['sources']} */
-const sources = {
-  "x86_64-linux": await getLatestInformation("linux-x64"),
-  "aarch64-linux": await getLatestInformation("linux-arm64"),
-  "aarch64-darwin": await getLatestInformation("darwin-arm64"),
-};
-/** @type {Information} */
-const information = { version, vscodeVersion, sources };
-fs.writeFileSync(path.join(import.meta.dirname, "./information.json"), JSON.stringify(information, null, 2) + "\n", "utf-8");
-console.log(`[update] Updating Antigravity complete, version: ${version}, vscodeVersion: ${vscodeVersion}`);
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6d4e396cf700..4696e97fff75 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -305,6 +305,9 @@ mapAliases {
   ansible_2_18 = throw "ansible_2_18 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
   ansible_2_19 = throw "ansible_2_19 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
   antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
+  antigravity = warnAlias "'antigravity' has been renamed to 'antigravity-ide'" antigravity-ide; # Added 2026-05-20
+  antigravity-fhs = warnAlias "'antigravity-fhs' has been renamed to 'antigravity-ide-fhs'" antigravity-ide-fhs; # Added 2026-05-20
+  antigravity-fhsWithPackages = warnAlias "'antigravity-fhsWithPackages' has been renamed to 'antigravity-ide-fhsWithPackages'" antigravity-ide-fhsWithPackages; # Added 2026-05-20
   antlr4_8 = throw "antlr4_8 has been removed. Consider using a more recent version of antlr4"; # Added 2025-10-20
   ao = throw "'ao' has been renamed to/replaced by 'libfive'"; # Converted to throw 2025-10-27
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05dd387e94af..a552d5bc492e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9633,8 +9633,8 @@ with pkgs;
   vscodium-fhs = vscodium.fhs;
   vscodium-fhsWithPackages = vscodium.fhsWithPackages;
 
-  antigravity-fhs = antigravity.fhs;
-  antigravity-fhsWithPackages = antigravity.fhsWithPackages;
+  antigravity-ide-fhs = antigravity-ide.fhs;
+  antigravity-ide-fhsWithPackages = antigravity-ide.fhsWithPackages;
 
   code-cursor-fhs = code-cursor.fhs;
   code-cursor-fhsWithPackages = code-cursor.fhsWithPackages;
