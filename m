From: "HenrijsS" <henrijs.sprogis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add Windsurf-Next as a package
Date: Thu, 23 Apr 2026 15:33:08 +0000
Message-ID: <512815.patch.b424df2fde46@nixpkgs.nixlore.dev>
In-Reply-To: <512815@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815/commits/b424df2fde46a9a70fb309fd9fb17a431d4485d6
X-GitHub-Login: HenrijsS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsurf-next/info.json       | 20 +++++
 pkgs/by-name/wi/windsurf-next/package.nix     | 60 +++++++++++++
 .../wi/windsurf-next/update/.gitignore        |  2 +
 .../wi/windsurf-next/update/package.json      | 12 +++
 .../wi/windsurf-next/update/tsconfig.json     |  9 ++
 .../wi/windsurf-next/update/update.mts        | 84 +++++++++++++++++++
 6 files changed, 187 insertions(+)
 create mode 100644 pkgs/by-name/wi/windsurf-next/info.json
 create mode 100644 pkgs/by-name/wi/windsurf-next/package.nix
 create mode 100644 pkgs/by-name/wi/windsurf-next/update/.gitignore
 create mode 100644 pkgs/by-name/wi/windsurf-next/update/package.json
 create mode 100644 pkgs/by-name/wi/windsurf-next/update/tsconfig.json
 create mode 100755 pkgs/by-name/wi/windsurf-next/update/update.mts

diff --git a/pkgs/by-name/wi/windsurf-next/info.json b/pkgs/by-name/wi/windsurf-next/info.json
new file mode 100644
index 000000000000..5468cf645909
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/info.json
@@ -0,0 +1,20 @@
+{
+  "aarch64-darwin": {
+    "version": "2.0.1067+next.08b5de9bae",
+    "vscodeVersion": "1.110.1",
+    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/next/08b5de9bae1728a5ad46386c9b8903192a125c51/Windsurf-darwin-arm64-2.0.1067+next.08b5de9bae.zip",
+    "sha256": "fbef22f36cec2bc6086c5ff3b7750ec190652e1755d2ae2a6d7332f77b5f9d16"
+  },
+  "x86_64-darwin": {
+    "version": "2.0.1067+next.08b5de9bae",
+    "vscodeVersion": "1.110.1",
+    "url": "https://windsurf-stable.codeiumdata.com/darwin-x64/next/08b5de9bae1728a5ad46386c9b8903192a125c51/Windsurf-darwin-x64-2.0.1067+next.08b5de9bae.zip",
+    "sha256": "5d449094e2a2121059c45f38dba7901b0768fda12f2b8e1a492dd8d76af6f50e"
+  },
+  "x86_64-linux": {
+    "version": "2.0.1067+next.08b5de9bae",
+    "vscodeVersion": "1.110.1",
+    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/next/08b5de9bae1728a5ad46386c9b8903192a125c51/Windsurf-linux-x64-2.0.1067+next.08b5de9bae.tar.gz",
+    "sha256": "9f04433ef536baadef12ed9d25d52f49da00214724fb0afc5971fa48b15fa2d1"
+  }
+}
diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
new file mode 100644
index 000000000000..e452d8b27481
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/package.nix
@@ -0,0 +1,60 @@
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
+      or (throw "windsurf-next: unsupported system ${stdenv.hostPlatform.system}");
+in
+buildVscode {
+  inherit commandLineArgs useVSCodeRipgrep;
+
+  inherit (info) version vscodeVersion;
+  pname = "windsurf-next";
+
+  executableName = "windsurf-next";
+  longName = "Windsurf Next";
+  shortName = "windsurf-next";
+  libraryName = "windsurf-next";
+  iconName = "windsurf-next";
+
+  sourceRoot = if stdenv.hostPlatform.isDarwin then "Windsurf - Next.app" else "Windsurf";
+  sourceExecutableName = if stdenv.hostPlatform.isDarwin then "Windsurf - Next" else "windsurf-next";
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
+      The Windsurf Editor is where the work of developers and AI truly flow together, allowing for a coding experience that feels like literal magic.
+    '';
+    homepage = "https://windsurf.com";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      sarahec
+      xiaoxiangmoe
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
diff --git a/pkgs/by-name/wi/windsurf-next/update/.gitignore b/pkgs/by-name/wi/windsurf-next/update/.gitignore
new file mode 100644
index 000000000000..d5f19d89b308
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/update/.gitignore
@@ -0,0 +1,2 @@
+node_modules
+package-lock.json
diff --git a/pkgs/by-name/wi/windsurf-next/update/package.json b/pkgs/by-name/wi/windsurf-next/update/package.json
new file mode 100644
index 000000000000..d61a0d4ec9f5
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/update/package.json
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
diff --git a/pkgs/by-name/wi/windsurf-next/update/tsconfig.json b/pkgs/by-name/wi/windsurf-next/update/tsconfig.json
new file mode 100644
index 000000000000..347a07fb3e23
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/update/tsconfig.json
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
diff --git a/pkgs/by-name/wi/windsurf-next/update/update.mts b/pkgs/by-name/wi/windsurf-next/update/update.mts
new file mode 100755
index 000000000000..3fd9c79acf4d
--- /dev/null
+++ b/pkgs/by-name/wi/windsurf-next/update/update.mts
@@ -0,0 +1,84 @@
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
+const platforms = ["aarch64-darwin", "x86_64-darwin", "x86_64-linux"] as const;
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
+async function getInfo(
+  targetSystem: "darwin-arm64" | "darwin-x64" | "linux-x64",
+) {
+  const url =
+    `https://windsurf-next.codeium.com/api/update/${targetSystem}/stable/latest` as const;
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
+    "x86_64-darwin": await getInfo("darwin-x64"),
+    "x86_64-linux": await getInfo("linux-x64"),
+  };
+  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
+    console.log("[update] No updates found");
+    return;
+  }
+  for (const platform of platforms) {
+    console.log(
+      `[update] Updating Windsurf - Next ${platform} ${oldInfo[platform].version} -> ${info[platform].version}`,
+    );
+  }
+  await fsPromises.writeFile(
+    filePath,
+    JSON.stringify(info, null, 2) + "\n",
+    "utf-8",
+  );
+  console.log("[update] Updating Windsurf - Next complete");
+}
+
+if (process.argv[1] === __filename) {
+  main();
+}
