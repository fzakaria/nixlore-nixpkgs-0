From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsurf: rename to devin-desktop, bump to 3.3.18
Date: Fri, 26 Jun 2026 19:16:57 +0000
Message-ID: <535777.patch.f727724f2c81@nixpkgs.nixlore.dev>
In-Reply-To: <535777@nixpkgs.nixlore.dev>
References: <535777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535777/commits/f727724f2c81d46b13f9f02fc79bf344ed6c2d25
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://cognition.com/blog/introducing-devin-desktop

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/devin-desktop/info.json       | 14 ++++
 pkgs/by-name/de/devin-desktop/package.nix     | 59 +++++++++++++
 .../de/devin-desktop/update/.gitignore        |  2 +
 .../de/devin-desktop/update/package.json      | 12 +++
 .../de/devin-desktop/update/tsconfig.json     |  9 ++
 .../de/devin-desktop/update/update.mts        | 81 ++++++++++++++++++
 pkgs/by-name/wi/windsurf/info.json            | 20 -----
 pkgs/by-name/wi/windsurf/package.nix          | 59 -------------
 pkgs/by-name/wi/windsurf/update/.gitignore    |  2 -
 pkgs/by-name/wi/windsurf/update/package.json  | 12 ---
 pkgs/by-name/wi/windsurf/update/tsconfig.json |  9 --
 pkgs/by-name/wi/windsurf/update/update.mts    | 82 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 13 files changed, 178 insertions(+), 184 deletions(-)
 create mode 100644 pkgs/by-name/de/devin-desktop/info.json
 create mode 100644 pkgs/by-name/de/devin-desktop/package.nix
 create mode 100644 pkgs/by-name/de/devin-desktop/update/.gitignore
 create mode 100644 pkgs/by-name/de/devin-desktop/update/package.json
 create mode 100644 pkgs/by-name/de/devin-desktop/update/tsconfig.json
 create mode 100755 pkgs/by-name/de/devin-desktop/update/update.mts
 delete mode 100644 pkgs/by-name/wi/windsurf/info.json
 delete mode 100644 pkgs/by-name/wi/windsurf/package.nix
 delete mode 100644 pkgs/by-name/wi/windsurf/update/.gitignore
 delete mode 100644 pkgs/by-name/wi/windsurf/update/package.json
 delete mode 100644 pkgs/by-name/wi/windsurf/update/tsconfig.json
 delete mode 100755 pkgs/by-name/wi/windsurf/update/update.mts

diff --git a/pkgs/by-name/de/devin-desktop/info.json b/pkgs/by-name/de/devin-desktop/info.json
new file mode 100644
index 000000000000..5c45c061197d
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/info.json
@@ -0,0 +1,14 @@
+{
+  "aarch64-darwin": {
+    "version": "3.3.18",
+    "vscodeVersion": "1.110.1",
+    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/stable/16737566f57f3b53bde136375fe0544eca12fac4/Devin-darwin-arm64-3.3.18.zip",
+    "sha256": "7ac789baa5d818b09f6a62315d34b55dde02b0a409a22903d0228a819ea734e7"
+  },
+  "x86_64-linux": {
+    "version": "3.3.18",
+    "vscodeVersion": "1.110.1",
+    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/stable/16737566f57f3b53bde136375fe0544eca12fac4/Devin-linux-x64-3.3.18.tar.gz",
+    "sha256": "05c7fa988c324a1633038ebe90e217d17a7f188197a5070f397460864ef41292"
+  }
+}
diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
new file mode 100644
index 000000000000..d33b5d803dbf
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildVscode,
+  fetchurl,
+  nixosTests,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
+}:
+let
+  info =
+    (lib.importJSON ./info.json)."${stdenv.hostPlatform.system}"
+      or (throw "windsurf: unsupported system ${stdenv.hostPlatform.system}");
+in
+buildVscode {
+  inherit commandLineArgs useVSCodeRipgrep;
+
+  inherit (info) version vscodeVersion;
+
+  pname = "devin-desktop";
+
+  executableName = "devin-desktop";
+  longName = "devin-desktop";
+  shortName = "devin-desktop";
+  libraryName = "devin-desktop";
+  iconName = "devin-desktop";
+
+  sourceRoot = if stdenv.hostPlatform.isDarwin then "Devin.app" else "Devin";
+
+  src = fetchurl { inherit (info) url sha256; };
+
+  tests = nixosTests.vscodium;
+
+  updateScript = ./update/update.mts;
+
+  # Editing the `codium` binary (and shell scripts) within the app bundle causes the bundle's signature
+  # to be invalidated, which prevents launching starting with macOS Ventura, because VSCodium is notarized.
+  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "Agentic IDE powered by AI Flow paradigm";
+    longDescription = ''
+      The first agentic IDE, and then some.
+      Devin Desktop is where the work of developers and AI truly flow together, allowing for a coding experience that feels like literal magic.
+    '';
+    homepage = "https://devin.ai/desktop";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      sarahec
+      xiaoxiangmoe
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
diff --git a/pkgs/by-name/de/devin-desktop/update/.gitignore b/pkgs/by-name/de/devin-desktop/update/.gitignore
new file mode 100644
index 000000000000..d5f19d89b308
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/update/.gitignore
@@ -0,0 +1,2 @@
+node_modules
+package-lock.json
diff --git a/pkgs/by-name/de/devin-desktop/update/package.json b/pkgs/by-name/de/devin-desktop/update/package.json
new file mode 100644
index 000000000000..d61a0d4ec9f5
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/update/package.json
@@ -0,0 +1,12 @@
+{
+  "name": "windsurf-scripts",
+  "version": "1.0.0",
+  "scripts": {
+    "update": "node update.mts"
+  },
+  "dependencies": {
+    "@types/node": "^22.13.1",
+    "prettier": "^3.4.2",
+    "typescript": "^5.7.3"
+  }
+}
diff --git a/pkgs/by-name/de/devin-desktop/update/tsconfig.json b/pkgs/by-name/de/devin-desktop/update/tsconfig.json
new file mode 100644
index 000000000000..347a07fb3e23
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/update/tsconfig.json
@@ -0,0 +1,9 @@
+{
+  "compilerOptions": {
+    "allowJs": true,
+    "checkJs": true,
+    "module": "NodeNext",
+    "noEmit": true,
+    "strict": true
+  }
+}
diff --git a/pkgs/by-name/de/devin-desktop/update/update.mts b/pkgs/by-name/de/devin-desktop/update/update.mts
new file mode 100755
index 000000000000..f10048bfdbd4
--- /dev/null
+++ b/pkgs/by-name/de/devin-desktop/update/update.mts
@@ -0,0 +1,81 @@
+#!/usr/bin/env nix-shell
+/*
+#!nix-shell -i node --pure --packages cacert nodejs_latest
+*/
+import * as assert from "node:assert/strict";
+import * as fsPromises from "node:fs/promises";
+import * as path from "node:path";
+import * as process from "node:process";
+
+const __dirname = import.meta.dirname;
+const __filename = import.meta.filename;
+
+interface LatestInfo {
+  readonly url: string;
+  readonly sha256hash: string;
+  readonly windsurfVersion: string;
+  readonly productVersion: string;
+}
+
+const platforms = ["aarch64-darwin", "x86_64-linux"] as const;
+type Platform = (typeof platforms)[number];
+type InfoMap = Record<
+  Platform,
+  {
+    readonly version: string;
+    readonly vscodeVersion: string;
+    readonly url: string;
+    readonly sha256: string;
+  }
+>;
+
+async function getInfo(targetSystem: "darwin-arm64" | "linux-x64") {
+  const url =
+    `https://windsurf-stable.codeium.com/api/update/${targetSystem}/stable/latest` as const;
+
+  const response = await fetch(url);
+  assert.ok(response.ok, `Failed to fetch ${url}`);
+
+  const latestInfo: LatestInfo = JSON.parse(await response.text());
+  assert.ok(latestInfo.sha256hash, "sha256hash is required");
+  assert.ok(latestInfo.url, "url is required");
+  assert.ok(latestInfo.windsurfVersion, "windsurfVersion is required");
+  assert.ok(latestInfo.productVersion, "productVersion is required");
+  return {
+    version: latestInfo.windsurfVersion,
+    vscodeVersion: latestInfo.productVersion,
+    url: latestInfo.url,
+    sha256: latestInfo.sha256hash,
+  };
+}
+
+async function main() {
+  const filePath = path.join(__dirname, "../info.json");
+  const oldInfo = JSON.parse(
+    await fsPromises.readFile(filePath, { encoding: "utf-8" }),
+  );
+
+  const info: InfoMap = {
+    "aarch64-darwin": await getInfo("darwin-arm64"),
+    "x86_64-linux": await getInfo("linux-x64"),
+  };
+  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
+    console.log("[update] No updates found");
+    return;
+  }
+  for (const platform of platforms) {
+    console.log(
+      `[update] Updating Devin Desktop ${platform} ${oldInfo[platform].version} -> ${info[platform].version}`,
+    );
+  }
+  await fsPromises.writeFile(
+    filePath,
+    JSON.stringify(info, null, 2) + "\n",
+    "utf-8",
+  );
+  console.log("[update] Updating Devin Desktop complete");
+}
+
+if (process.argv[1] === __filename) {
+  main();
+}
diff --git a/pkgs/by-name/wi/windsurf/info.json b/pkgs/by-name/wi/windsurf/info.json
deleted file mode 100644
index 52ac71b50298..000000000000
--- a/pkgs/by-name/wi/windsurf/info.json
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  "aarch64-darwin": {
-    "version": "2.3.9",
-    "vscodeVersion": "1.110.1",
-    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/stable/a5d3f1ff990cabc0e8001cce6642bdb7ad429e73/Windsurf-darwin-arm64-2.3.9.zip",
-    "sha256": "35b11cd7307588fa11d4ec4690c2a5da8639e37659d68939e3a1dd46d9a105e3"
-  },
-  "x86_64-darwin": {
-    "version": "2.3.9",
-    "vscodeVersion": "1.110.1",
-    "url": "https://windsurf-stable.codeiumdata.com/darwin-x64/stable/a5d3f1ff990cabc0e8001cce6642bdb7ad429e73/Windsurf-darwin-x64-2.3.9.zip",
-    "sha256": "63a515c68f322653b901f1472184ca688102f9b8c0b598dec590eb648ead4211"
-  },
-  "x86_64-linux": {
-    "version": "2.3.9",
-    "vscodeVersion": "1.110.1",
-    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/stable/a5d3f1ff990cabc0e8001cce6642bdb7ad429e73/Windsurf-linux-x64-2.3.9.tar.gz",
-    "sha256": "874024744cd853b7c350fe514be19b0060fac39586253c3b7602d6869473eadc"
-  }
-}
diff --git a/pkgs/by-name/wi/windsurf/package.nix b/pkgs/by-name/wi/windsurf/package.nix
deleted file mode 100644
index 6f5e6c97c769..000000000000
--- a/pkgs/by-name/wi/windsurf/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildVscode,
-  fetchurl,
-  nixosTests,
-  commandLineArgs ? "",
-  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
-}:
-let
-  info =
-    (lib.importJSON ./info.json)."${stdenv.hostPlatform.system}"
-      or (throw "windsurf: unsupported system ${stdenv.hostPlatform.system}");
-in
-buildVscode {
-  inherit commandLineArgs useVSCodeRipgrep;
-
-  inherit (info) version vscodeVersion;
-  pname = "windsurf";
-
-  executableName = "windsurf";
-  longName = "Windsurf";
-  shortName = "windsurf";
-  libraryName = "windsurf";
-  iconName = "windsurf";
-
-  sourceRoot = if stdenv.hostPlatform.isDarwin then "Windsurf.app" else "Windsurf";
-
-  src = fetchurl { inherit (info) url sha256; };
-
-  tests = nixosTests.vscodium;
-
-  updateScript = ./update/update.mts;
-
-  # Editing the `codium` binary (and shell scripts) within the app bundle causes the bundle's signature
-  # to be invalidated, which prevents launching starting with macOS Ventura, because VSCodium is notarized.
-  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
-  dontFixup = stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "Agentic IDE powered by AI Flow paradigm";
-    longDescription = ''
-      The first agentic IDE, and then some.
-      The Windsurf Editor is where the work of developers and AI truly flow together, allowing for a coding experience that feels like literal magic.
-    '';
-    homepage = "https://codeium.com/windsurf";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      sarahec
-      xiaoxiangmoe
-    ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-  };
-}
diff --git a/pkgs/by-name/wi/windsurf/update/.gitignore b/pkgs/by-name/wi/windsurf/update/.gitignore
deleted file mode 100644
index d5f19d89b308..000000000000
--- a/pkgs/by-name/wi/windsurf/update/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-node_modules
-package-lock.json
diff --git a/pkgs/by-name/wi/windsurf/update/package.json b/pkgs/by-name/wi/windsurf/update/package.json
deleted file mode 100644
index d61a0d4ec9f5..000000000000
--- a/pkgs/by-name/wi/windsurf/update/package.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "name": "windsurf-scripts",
-  "version": "1.0.0",
-  "scripts": {
-    "update": "node update.mts"
-  },
-  "dependencies": {
-    "@types/node": "^22.13.1",
-    "prettier": "^3.4.2",
-    "typescript": "^5.7.3"
-  }
-}
diff --git a/pkgs/by-name/wi/windsurf/update/tsconfig.json b/pkgs/by-name/wi/windsurf/update/tsconfig.json
deleted file mode 100644
index 347a07fb3e23..000000000000
--- a/pkgs/by-name/wi/windsurf/update/tsconfig.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "compilerOptions": {
-    "allowJs": true,
-    "checkJs": true,
-    "module": "NodeNext",
-    "noEmit": true,
-    "strict": true
-  }
-}
diff --git a/pkgs/by-name/wi/windsurf/update/update.mts b/pkgs/by-name/wi/windsurf/update/update.mts
deleted file mode 100755
index 64fad0bbd59f..000000000000
--- a/pkgs/by-name/wi/windsurf/update/update.mts
+++ /dev/null
@@ -1,82 +0,0 @@
-#!/usr/bin/env nix-shell
-/*
-#!nix-shell -i node --pure --packages cacert nodejs_latest
-*/
-import * as assert from "node:assert/strict";
-import * as fsPromises from "node:fs/promises";
-import * as path from "node:path";
-import * as process from "node:process";
-
-const __dirname = import.meta.dirname;
-const __filename = import.meta.filename;
-
-interface LatestInfo {
-  readonly url: string;
-  readonly sha256hash: string;
-  readonly windsurfVersion: string;
-  readonly productVersion: string;
-}
-
-const platforms = ["aarch64-darwin", "x86_64-darwin", "x86_64-linux"] as const;
-type Platform = (typeof platforms)[number];
-type InfoMap = Record<
-  Platform,
-  {
-    readonly version: string;
-    readonly vscodeVersion: string;
-    readonly url: string;
-    readonly sha256: string;
-  }
->;
-
-async function getInfo(targetSystem: "darwin-arm64" | "darwin-x64" | "linux-x64") {
-  const url =
-    `https://windsurf-stable.codeium.com/api/update/${targetSystem}/stable/latest` as const;
-
-  const response = await fetch(url);
-  assert.ok(response.ok, `Failed to fetch ${url}`);
-
-  const latestInfo: LatestInfo = JSON.parse(await response.text());
-  assert.ok(latestInfo.sha256hash, "sha256hash is required");
-  assert.ok(latestInfo.url, "url is required");
-  assert.ok(latestInfo.windsurfVersion, "windsurfVersion is required");
-  assert.ok(latestInfo.productVersion, "productVersion is required");
-  return {
-    version: latestInfo.windsurfVersion,
-    vscodeVersion: latestInfo.productVersion,
-    url: latestInfo.url,
-    sha256: latestInfo.sha256hash,
-  };
-}
-
-async function main() {
-  const filePath = path.join(__dirname, "../info.json");
-  const oldInfo = JSON.parse(
-    await fsPromises.readFile(filePath, { encoding: "utf-8" }),
-  );
-
-  const info: InfoMap = {
-    "aarch64-darwin": await getInfo("darwin-arm64"),
-    "x86_64-darwin": await getInfo("darwin-x64"),
-    "x86_64-linux": await getInfo("linux-x64"),
-  };
-  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
-    console.log("[update] No updates found");
-    return;
-  }
-  for (const platform of platforms) {
-    console.log(
-      `[update] Updating Windsurf ${platform} ${oldInfo[platform].version} -> ${info[platform].version}`,
-    );
-  }
-  await fsPromises.writeFile(
-    filePath,
-    JSON.stringify(info, null, 2) + "\n",
-    "utf-8",
-  );
-  console.log("[update] Updating Windsurf complete");
-}
-
-if (process.argv[1] === __filename) {
-  main();
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8623d3b89d7..986a37e07249 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2350,6 +2350,7 @@ mapAliases {
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
+  windsurf = warnAlias "'windsurf' has been rebranded and replaced as 'devin-desktop'" devin-desktop;
   wineWayland = throw "'wineWayland' has been renamed to/replaced by 'wine-wayland'"; # Converted to throw 2025-10-27
   wineWowPackages =
     warnAlias
