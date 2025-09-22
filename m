From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-oss: init at 1.104.3
Date: Mon, 22 Sep 2025 15:11:01 +0000
Message-ID: <445245.patch.9b11e6f34a5a@nixpkgs.nixlore.dev>
In-Reply-To: <445245@nixpkgs.nixlore.dev>
References: <445245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445245/commits/9b11e6f34a5a935de91f278f24fd6c3b279bac10
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-oss/commit.json          |   6 +
 pkgs/by-name/co/code-oss/package.nix          | 274 +++++
 pkgs/by-name/co/code-oss/patches/cc.patch     |  15 +
 pkgs/by-name/co/code-oss/patches/date.patch   | 238 +++++
 .../code-oss/patches/emmetio-css-parser.patch |  37 +
 .../co/code-oss/patches/git-config.patch      |  14 +
 .../co/code-oss/patches/node-gyp.patch        | 978 ++++++++++++++++++
 .../co/code-oss/patches/npm-install.patch     |  14 +
 pkgs/by-name/co/code-oss/update.sh            |  12 +
 pkgs/top-level/all-packages.nix               |   4 +
 10 files changed, 1592 insertions(+)
 create mode 100644 pkgs/by-name/co/code-oss/commit.json
 create mode 100644 pkgs/by-name/co/code-oss/package.nix
 create mode 100644 pkgs/by-name/co/code-oss/patches/cc.patch
 create mode 100644 pkgs/by-name/co/code-oss/patches/date.patch
 create mode 100644 pkgs/by-name/co/code-oss/patches/emmetio-css-parser.patch
 create mode 100644 pkgs/by-name/co/code-oss/patches/git-config.patch
 create mode 100644 pkgs/by-name/co/code-oss/patches/node-gyp.patch
 create mode 100644 pkgs/by-name/co/code-oss/patches/npm-install.patch
 create mode 100755 pkgs/by-name/co/code-oss/update.sh

diff --git a/pkgs/by-name/co/code-oss/commit.json b/pkgs/by-name/co/code-oss/commit.json
new file mode 100644
index 000000000000..26b200aaed00
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/commit.json
@@ -0,0 +1,6 @@
+{
+  "sha": "e3a5acfb517a443235981655413d566533107e92",
+  "committer": {
+    "date": "2025-09-23T22:00:30Z"
+  }
+}
diff --git a/pkgs/by-name/co/code-oss/package.nix b/pkgs/by-name/co/code-oss/package.nix
new file mode 100644
index 000000000000..80695297a22f
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/package.nix
@@ -0,0 +1,274 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs_22,
+  electron_37-bin,
+  prefetch-npm-deps,
+  vscode-generic,
+  writableTmpDirAsHomeHook,
+  which,
+  jq,
+  pkg-config,
+  krb5,
+  node-gyp,
+  writeShellScriptBin,
+  cctools,
+  xcbuild,
+  clang_19,
+  ripgrep,
+  runCommand,
+  libsecret,
+  xorg,
+  vscode-extensions,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? false,
+}:
+let
+  inherit (stdenv) hostPlatform;
+  inherit (hostPlatform.node) arch platform;
+  commitInfo = lib.importJSON ./commit.json;
+  nodejs = nodejs_22;
+  electron = electron_37-bin;
+  electron-dist-zip = electron_37-bin.src;
+  cache-dir =
+    if hostPlatform.isDarwin then
+      "$HOME/Library/Caches"
+    else if hostPlatform.isLinux then
+      "$HOME/.cache"
+    else
+      throw "Unknown platform: ${platform}";
+
+  ripgrep-tgz = runCommand "ripgrep-${ripgrep.version}.tar.gz" { } ''
+    tar -czf $out -C ${ripgrep}/bin rg
+  '';
+  ripgrep-scripts =
+    let
+      vscode-ripgrep-package-version = "1.15.14";
+      # see https://github.com/microsoft/vscode-ripgrep/blob/v1.15.14/lib/postinstall.js#L21
+      version = "v13.0.0-13";
+      multi_arch_linux_version = "v13.0.0-4";
+      # see https://github.com/microsoft/vscode-ripgrep/blob/v1.15.14/lib/postinstall.js#L29-L51
+      target =
+        if platform == "darwin" then
+          (if arch == "arm64" then "aarch64-apple-darwin" else "x86_64-apple-darwin")
+        else if platform == "win32" then
+          (
+            if arch == "x64" then
+              "x86_64-pc-windows-msvc"
+            else if arch == "arm64" then
+              "aarch64-pc-windows-msvc"
+            else
+              "i686-pc-windows-msvc"
+          )
+        else if platform == "linux" then
+          (
+            if arch == "x64" then
+              "x86_64-unknown-linux-musl"
+            else if arch == "arm" then
+              "arm-unknown-linux-gnueabihf"
+            else if arch == "armv7l" then
+              "arm-unknown-linux-gnueabihf"
+            else if arch == "arm64" then
+              "aarch64-unknown-linux-musl"
+            else if arch == "ppc64" then
+              "powerpc64le-unknown-linux-gnu"
+            else if arch == "riscv64" then
+              "riscv64gc-unknown-linux-gnu"
+            else if arch == "s390x" then
+              "s390x-unknown-linux-gnu"
+            else
+              "i686-unknown-linux-musl"
+          )
+        else
+          throw "Unknown platform: ${platform}";
+      # see https://github.com/microsoft/vscode-ripgrep/blob/v1.15.14/lib/download.js#L323
+      ext = if platform == "win32" then "zip" else "tar.gz";
+      # see https://github.com/microsoft/vscode-ripgrep/blob/v1.15.14/lib/postinstall.js#L106
+      version' =
+        if
+          target == "arm-unknown-linux-gnueabihf"
+          || target == "powerpc64le-unknown-linux-gnu"
+          || target == "s390x-unknown-linux-gnu"
+        then
+          multi_arch_linux_version
+        else
+          version;
+    in
+    ''
+      mkdir $TMPDIR/vscode-ripgrep-cache-${vscode-ripgrep-package-version}
+      ln -s ${ripgrep-tgz} $TMPDIR/vscode-ripgrep-cache-${vscode-ripgrep-package-version}/ripgrep-${version'}-${target}.${ext}
+    '';
+
+  code-oss-build = stdenv.mkDerivation (finalAttrs: {
+    pname = "code-oss";
+    version = "1.104.3";
+
+    src = fetchFromGitHub {
+      owner = "microsoft";
+      repo = "vscode";
+      tag = finalAttrs.version;
+      hash = "sha256-wpB/Pp/Z7vmT7OZdaFG8bEQOhA5s65bEEd4fu/1mWd8=";
+    };
+
+    patches = [
+      ./patches/cc.patch
+      ./patches/date.patch
+      ./patches/emmetio-css-parser.patch
+      ./patches/git-config.patch
+      ./patches/node-gyp.patch
+      ./patches/npm-install.patch
+    ];
+
+    npmDeps = stdenvNoCC.mkDerivation {
+      name = "code-oss-${finalAttrs.version}-npm-deps";
+      inherit (finalAttrs) src patches;
+
+      nativeBuildInputs = [ prefetch-npm-deps ];
+
+      buildPhase = ''
+        FORCE_EMPTY_CACHE=true find . -name package-lock.json -exec sh -c 'echo prefetch-npm-deps {} \$out && prefetch-npm-deps {} $out' \;
+        rm $out/package-lock.json
+      '';
+
+      outputHashMode = "recursive";
+      outputHash = "sha256-h7zhJdE3IjW/Xj9ajFLW5TjvdBByRjH1/+sviE+YFyA=";
+    };
+
+    buildInputs = [
+      krb5
+    ]
+    ++ lib.optionals hostPlatform.isLinux [
+      libsecret
+      xorg.libX11
+      xorg.libxkbfile
+    ];
+    nativeBuildInputs = [
+      writableTmpDirAsHomeHook
+      nodejs
+      nodejs.python
+      which
+      jq
+      pkg-config
+      node-gyp
+      (writeShellScriptBin "npm-install-script" ''
+        source $stdenv/setup
+        npm ci --ignore-scripts
+        patchShebangs node_modules
+        npm rebuild
+        patchShebangs node_modules
+      '')
+    ]
+    ++ lib.optionals hostPlatform.isDarwin [
+      cctools.libtool
+      xcbuild
+      clang_19 # clang_20 breaks @vscode/spdlog
+    ];
+    strictDeps = true;
+
+    env = {
+      BUILD_DATE = commitInfo.committer.date;
+      BUILD_SOURCEVERSION = commitInfo.sha;
+      npm_install_command = "npm-install-script";
+      PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "true";
+      ELECTRON_SKIP_BINARY_DOWNLOAD = "true";
+    };
+    buildPhase = ''
+      runHook preBuild
+
+      cp -r "$npmDeps" "$TMPDIR/cache"
+      chmod -R 700 "$TMPDIR/cache"
+      cachePath="$TMPDIR/cache"
+      export npm_config_cache="$cachePath"
+      export npm_config_offline="true"
+      export npm_config_progress="false"
+
+      mkdir -p "${cache-dir}/node-gyp/${electron.version}"
+      echo 11 > "${cache-dir}/node-gyp/${electron.version}/installVersion"
+      ln -s "${electron.headers}/include" "${cache-dir}/node-gyp/${electron.version}/include"
+
+      mkdir -p "${cache-dir}/node-gyp/${nodejs.version}"
+      echo 11 > "${cache-dir}/node-gyp/${nodejs.version}/installVersion"
+      ln -s "${nodejs}/include" "${cache-dir}/node-gyp/${nodejs.version}/include"
+
+      substituteInPlace remote/.npmrc \
+        --replace-fail "$(cat .nvmrc)" "${nodejs.version}"
+      substituteInPlace .npmrc \
+        --replace-fail "$(jq -r '.packages["node_modules/electron"].version' package-lock.json)" "${electron.version}"
+
+      mkdir -p ${cache-dir}/electron/$(printf 'https://github.com/electron/electron/releases/download/v${electron.version}' | sha256sum | cut -f1 -d' ')/
+      ln -s ${electron-dist-zip} ${cache-dir}/electron/$(printf 'https://github.com/electron/electron/releases/download/v${electron.version}' | sha256sum | cut -f1 -d' ')/electron-v${electron.version}-${platform}-${arch}.zip
+
+      ${ripgrep-scripts}
+
+      ln -s ${vscode-extensions.ms-vscode.js-debug-companion.vsix} ./ms-vscode.js-debug-companion.vsix
+      ln -s ${vscode-extensions.ms-vscode.js-debug.vsix} ./ms-vscode.js-debug.vsix
+      ln -s ${vscode-extensions.ms-vscode.vscode-js-profile-table.vsix} ./ms-vscode.vscode-js-profile-table.vsix
+
+      jq \
+        --arg js_debug_companion_vsix_sha "$(sha256sum ./ms-vscode.js-debug-companion.vsix | cut -d' ' -f1)" \
+        --arg js_debug_vsix_sha "$(sha256sum ./ms-vscode.js-debug.vsix | cut -d' ' -f1)" \
+        --arg vscode_js_profile_table_vsix_sha "$(sha256sum ./ms-vscode.vscode-js-profile-table.vsix | cut -d' ' -f1)" \
+        '.builtInExtensions |=
+          map(if .name == "ms-vscode.js-debug-companion"      then del(.repo) | .vsix = "./\(.name).vsix" | .sha256 = $js_debug_companion_vsix_sha
+            elif .name == "ms-vscode.js-debug"                then del(.repo) | .vsix = "./\(.name).vsix" | .sha256 = $js_debug_vsix_sha
+            elif .name == "ms-vscode.vscode-js-profile-table" then del(.repo) | .vsix = "./\(.name).vsix" | .sha256 = $vscode_js_profile_table_vsix_sha
+            else . end)' product.json > product.json.tmp && mv product.json.tmp product.json
+
+      substituteInPlace build/lib/electron.ts --replace-fail 'validateChecksum: true' 'validateChecksum: false'
+      substituteInPlace build/lib/electron.js --replace-fail 'validateChecksum: true' 'validateChecksum: false'
+      substituteInPlace src/vs/platform/dialogs/electron-browser/dialog.ts \
+        --replace-fail "isLinuxSnap ? ' snap'" "isLinuxSnap === isLinuxSnap ? ' nix'"
+
+      npm-install-script
+
+      substituteInPlace node_modules/@vscode/gulp-electron/src/download.js \
+        --replace-fail 'let downloadOpts = {' 'let downloadOpts = { unsafelyDisableChecksums: true,'
+
+      node --run gulp -- vscode-${platform}-${arch}
+    ''
+    + lib.optionalString hostPlatform.isDarwin ''
+      mv "../VSCode-${platform}-${arch}/Code - OSS.app" $out
+    ''
+    + lib.optionalString hostPlatform.isLinux ''
+      mv "../VSCode-${platform}-${arch}" $out
+    ''
+    + ''
+      runHook postBuild
+    '';
+  });
+in
+vscode-generic {
+  inherit commandLineArgs useVSCodeRipgrep;
+
+  inherit (code-oss-build) version;
+  pname = "code-oss";
+
+  executableName = "code-oss";
+  sourceExecutableName = if hostPlatform.isDarwin then "code" else "code-oss";
+  longName = "Code - OSS";
+  shortName = "code-oss";
+  libraryName = "code-oss";
+
+  src = code-oss-build;
+  sourceRoot = "";
+
+  updateScript = ./update.sh;
+
+  meta = {
+    description = "Code editor developed by Microsoft";
+    mainProgram = "code-oss";
+    longDescription = ''
+      Code editor developed by Microsoft. It includes support for debugging,
+      embedded Git control, syntax highlighting, intelligent code completion,
+      snippets, and code refactoring. It is also customizable, so users can
+      change the editor's theme, keyboard shortcuts, and preferences
+    '';
+    homepage = "https://github.com/microsoft/vscode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+    ];
+  };
+}
diff --git a/pkgs/by-name/co/code-oss/patches/cc.patch b/pkgs/by-name/co/code-oss/patches/cc.patch
new file mode 100644
index 000000000000..a9af105c518a
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/cc.patch
@@ -0,0 +1,15 @@
+diff --git a/build/npm/postinstall.js b/build/npm/postinstall.js
+index a66b28cfb9c..f566dbd1fb2 100644
+--- a/build/npm/postinstall.js
++++ b/build/npm/postinstall.js
+@@ -134,10 +134,6 @@ for (let dir of dirs) {
+ 				...process.env
+ 			},
+ 		}
+-		if (process.env['CC']) { opts.env['CC'] = 'gcc'; }
+-		if (process.env['CXX']) { opts.env['CXX'] = 'g++'; }
+-		if (process.env['CXXFLAGS']) { opts.env['CXXFLAGS'] = ''; }
+-		if (process.env['LDFLAGS']) { opts.env['LDFLAGS'] = ''; }
+ 
+ 		setNpmrcConfig('build', opts.env);
+ 		npmInstall('build', opts);
diff --git a/pkgs/by-name/co/code-oss/patches/date.patch b/pkgs/by-name/co/code-oss/patches/date.patch
new file mode 100644
index 000000000000..a131b9d35c4d
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/date.patch
@@ -0,0 +1,238 @@
+diff --git a/build/azure-pipelines/common/codesign.js b/build/azure-pipelines/common/codesign.js
+index 4e82538d105..2699efb6749 100644
+--- a/build/azure-pipelines/common/codesign.js
++++ b/build/azure-pipelines/common/codesign.js
+@@ -8,8 +8,9 @@ exports.spawnCodesignProcess = spawnCodesignProcess;
+  *  Licensed under the MIT License. See License.txt in the project root for license information.
+  *--------------------------------------------------------------------------------------------*/
+ const zx_1 = require("zx");
++const util_1 = require("../../lib/util");
+ function printBanner(title) {
+-    title = `${title} (${new Date().toISOString()})`;
++    title = `${title} (${(0, util_1.getDate)().toISOString()})`;
+     console.log('\n');
+     console.log('#'.repeat(75));
+     console.log(`# ${title.padEnd(71)} #`);
+diff --git a/build/azure-pipelines/common/codesign.ts b/build/azure-pipelines/common/codesign.ts
+index 9f26b3924b5..559ab052cd1 100644
+--- a/build/azure-pipelines/common/codesign.ts
++++ b/build/azure-pipelines/common/codesign.ts
+@@ -4,9 +4,10 @@
+  *--------------------------------------------------------------------------------------------*/
+ 
+ import { $, ProcessPromise } from 'zx';
++import { getDate } from '../../lib/util';
+ 
+ export function printBanner(title: string) {
+-	title = `${title} (${new Date().toISOString()})`;
++	title = `${title} (${getDate().toISOString()})`;
+ 
+ 	console.log('\n');
+ 	console.log('#'.repeat(75));
+diff --git a/build/azure-pipelines/common/createBuild.js b/build/azure-pipelines/common/createBuild.js
+index feb06cbe67f..cde7d05d0ba 100644
+--- a/build/azure-pipelines/common/createBuild.js
++++ b/build/azure-pipelines/common/createBuild.js
+@@ -7,6 +7,7 @@ Object.defineProperty(exports, "__esModule", { value: true });
+ const identity_1 = require("@azure/identity");
+ const cosmos_1 = require("@azure/cosmos");
+ const retry_1 = require("./retry");
++const util_1 = require("../../lib/util");
+ if (process.argv.length !== 3) {
+     console.error('Usage: node createBuild.js VERSION');
+     process.exit(-1);
+@@ -31,7 +32,7 @@ async function main() {
+     console.log('Commit:', commit);
+     const build = {
+         id: commit,
+-        timestamp: (new Date()).getTime(),
++        timestamp: (0, util_1.getDate)().getTime(),
+         version,
+         isReleased: false,
+         private: process.env['VSCODE_PRIVATE_BUILD']?.toLowerCase() === 'true',
+diff --git a/build/azure-pipelines/common/createBuild.ts b/build/azure-pipelines/common/createBuild.ts
+index 6afeb01e6cc..24f0a7b67b6 100644
+--- a/build/azure-pipelines/common/createBuild.ts
++++ b/build/azure-pipelines/common/createBuild.ts
+@@ -6,6 +6,7 @@
+ import { ClientAssertionCredential } from '@azure/identity';
+ import { CosmosClient } from '@azure/cosmos';
+ import { retry } from './retry';
++import { getDate } from '../../lib/util';
+ 
+ if (process.argv.length !== 3) {
+ 	console.error('Usage: node createBuild.js VERSION');
+@@ -37,7 +38,7 @@ async function main(): Promise<void> {
+ 
+ 	const build = {
+ 		id: commit,
+-		timestamp: (new Date()).getTime(),
++		timestamp: getDate().getTime(),
+ 		version,
+ 		isReleased: false,
+ 		private: process.env['VSCODE_PRIVATE_BUILD']?.toLowerCase() === 'true',
+diff --git a/build/gulpfile.vscode.linux.js b/build/gulpfile.vscode.linux.js
+index 9cf6411e46a..e08f7bab35e 100644
+--- a/build/gulpfile.vscode.linux.js
++++ b/build/gulpfile.vscode.linux.js
+@@ -10,7 +10,7 @@ const replace = require('gulp-replace');
+ const rename = require('gulp-rename');
+ const es = require('event-stream');
+ const vfs = require('vinyl-fs');
+-const { rimraf } = require('./lib/util');
++const { rimraf, getDate } = require('./lib/util');
+ const { getVersion } = require('./lib/getVersion');
+ const task = require('./lib/task');
+ const packageJson = require('../package.json');
+@@ -25,7 +25,7 @@ const exec = util.promisify(cp.exec);
+ const root = path.dirname(__dirname);
+ const commit = getVersion(root);
+ 
+-const linuxPackageRevision = Math.floor(new Date().getTime() / 1000);
++const linuxPackageRevision = Math.floor(getDate().getTime() / 1000);
+ 
+ /**
+  * @param {string} arch
+diff --git a/build/lib/date.js b/build/lib/date.js
+index d189815ab06..c8d84256748 100644
+--- a/build/lib/date.js
++++ b/build/lib/date.js
+@@ -11,6 +11,7 @@ exports.readISODate = readISODate;
+  *--------------------------------------------------------------------------------------------*/
+ const path_1 = __importDefault(require("path"));
+ const fs_1 = __importDefault(require("fs"));
++const util_1 = require("./util");
+ const root = path_1.default.join(__dirname, '..', '..');
+ /**
+  * Writes a `outDir/date` file with the contents of the build
+@@ -21,7 +22,7 @@ function writeISODate(outDir) {
+     const result = () => new Promise((resolve, _) => {
+         const outDirectory = path_1.default.join(root, outDir);
+         fs_1.default.mkdirSync(outDirectory, { recursive: true });
+-        const date = new Date().toISOString();
++        const date = (0, util_1.getDate)().toISOString();
+         fs_1.default.writeFileSync(path_1.default.join(outDirectory, 'date'), date, 'utf8');
+         resolve();
+     });
+diff --git a/build/lib/date.ts b/build/lib/date.ts
+index 8a933178952..5bc20ecc61b 100644
+--- a/build/lib/date.ts
++++ b/build/lib/date.ts
+@@ -5,6 +5,7 @@
+ 
+ import path from 'path';
+ import fs from 'fs';
++import { getDate } from './util';
+ 
+ const root = path.join(__dirname, '..', '..');
+ 
+@@ -18,7 +19,7 @@ export function writeISODate(outDir: string) {
+ 		const outDirectory = path.join(root, outDir);
+ 		fs.mkdirSync(outDirectory, { recursive: true });
+ 
+-		const date = new Date().toISOString();
++		const date = getDate().toISOString();
+ 		fs.writeFileSync(path.join(outDirectory, 'date'), date, 'utf8');
+ 
+ 		resolve();
+diff --git a/build/lib/electron.js b/build/lib/electron.js
+index 0602307f4c3..d0e4e276dcc 100644
+--- a/build/lib/electron.js
++++ b/build/lib/electron.js
+@@ -213,7 +213,7 @@ exports.config = {
+             urlSchemes: [product.urlProtocol]
+         }],
+     darwinForceDarkModeSupport: true,
+-    darwinCredits: darwinCreditsTemplate ? Buffer.from(darwinCreditsTemplate({ commit: commit, date: new Date().toISOString() })) : undefined,
++    darwinCredits: darwinCreditsTemplate ? Buffer.from(darwinCreditsTemplate({ commit: commit, date: util.getDate().toISOString() })) : undefined,
+     linuxExecutableName: product.applicationName,
+     winIcon: 'resources/win32/code.ico',
+     token: process.env['GITHUB_TOKEN'],
+diff --git a/build/lib/electron.ts b/build/lib/electron.ts
+index 3bb047dfcee..97f8c09c383 100644
+--- a/build/lib/electron.ts
++++ b/build/lib/electron.ts
+@@ -194,7 +194,7 @@ export const config = {
+ 		urlSchemes: [product.urlProtocol]
+ 	}],
+ 	darwinForceDarkModeSupport: true,
+-	darwinCredits: darwinCreditsTemplate ? Buffer.from(darwinCreditsTemplate({ commit: commit, date: new Date().toISOString() })) : undefined,
++	darwinCredits: darwinCreditsTemplate ? Buffer.from(darwinCreditsTemplate({ commit: commit, date: util.getDate().toISOString() })) : undefined,
+ 	linuxExecutableName: product.applicationName,
+ 	winIcon: 'resources/win32/code.ico',
+ 	token: process.env['GITHUB_TOKEN'],
+diff --git a/build/lib/policies.js b/build/lib/policies.js
+index d2ef760870d..42b607c4248 100644
+--- a/build/lib/policies.js
++++ b/build/lib/policies.js
+@@ -13,6 +13,7 @@ const path_1 = __importDefault(require("path"));
+ const byline_1 = __importDefault(require("byline"));
+ const ripgrep_1 = require("@vscode/ripgrep");
+ const tree_sitter_1 = __importDefault(require("tree-sitter"));
++const util_1 = require("./util");
+ const { typescript } = require('tree-sitter-typescript');
+ const product = require('../../product.json');
+ const packageJson = require('../../package.json');
+@@ -642,7 +643,7 @@ function renderProfileManifest(appName, bundleIdentifier, _versions, _categories
+     <key>pfm_interaction</key>
+     <string>combined</string>
+     <key>pfm_last_modified</key>
+-    <date>${new Date().toISOString().replace(/\.\d+Z$/, 'Z')}</date>
++    <date>${(0, util_1.getDate)().toISOString().replace(/\.\d+Z$/, 'Z')}</date>
+     <key>pfm_platforms</key>
+     <array>
+         <string>macOS</string>
+diff --git a/build/lib/policies.ts b/build/lib/policies.ts
+index 381d2f4c1ac..b7098e54e19 100644
+--- a/build/lib/policies.ts
++++ b/build/lib/policies.ts
+@@ -9,6 +9,7 @@ import path from 'path';
+ import byline from 'byline';
+ import { rgPath } from '@vscode/ripgrep';
+ import Parser from 'tree-sitter';
++import { getDate } from './util';
+ const { typescript } = require('tree-sitter-typescript');
+ const product = require('../../product.json');
+ const packageJson = require('../../package.json');
+@@ -849,7 +850,7 @@ function renderProfileManifest(appName: string, bundleIdentifier: string, _versi
+     <key>pfm_interaction</key>
+     <string>combined</string>
+     <key>pfm_last_modified</key>
+-    <date>${new Date().toISOString().replace(/\.\d+Z$/, 'Z')}</date>
++    <date>${getDate().toISOString().replace(/\.\d+Z$/, 'Z')}</date>
+     <key>pfm_platforms</key>
+     <array>
+         <string>macOS</string>
+diff --git a/build/lib/util.js b/build/lib/util.js
+index 389b9e0cd4f..0b2a76c3dab 100644
+--- a/build/lib/util.js
++++ b/build/lib/util.js
+@@ -22,6 +22,7 @@ exports.rebase = rebase;
+ exports.filter = filter;
+ exports.streamToPromise = streamToPromise;
+ exports.getElectronVersion = getElectronVersion;
++exports.getDate = getDate;
+ /*---------------------------------------------------------------------------------------------
+  *  Copyright (c) Microsoft Corporation. All rights reserved.
+  *  Licensed under the MIT License. See License.txt in the project root for license information.
+@@ -311,4 +312,7 @@ function getElectronVersion() {
+     const msBuildId = /^ms_build_id="(.*)"$/m.exec(npmrc)[1];
+     return { electronVersion, msBuildId };
+ }
++function getDate() {
++    return process.env.BUILD_DATE ? new Date(process.env.BUILD_DATE) : new Date();
++}
+ //# sourceMappingURL=util.js.map
+\ No newline at end of file
+diff --git a/build/lib/util.ts b/build/lib/util.ts
+index 49313429da9..9baab5702d6 100644
+--- a/build/lib/util.ts
++++ b/build/lib/util.ts
+@@ -378,3 +378,7 @@ export function getElectronVersion(): Record<string, string> {
+ 	const msBuildId = /^ms_build_id="(.*)"$/m.exec(npmrc)![1];
+ 	return { electronVersion, msBuildId };
+ }
++
++export function getDate() {
++	return process.env.BUILD_DATE ? new Date(process.env.BUILD_DATE) : new Date()
++}
diff --git a/pkgs/by-name/co/code-oss/patches/emmetio-css-parser.patch b/pkgs/by-name/co/code-oss/patches/emmetio-css-parser.patch
new file mode 100644
index 000000000000..2a9e34b27b64
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/emmetio-css-parser.patch
@@ -0,0 +1,37 @@
+diff --git a/extensions/emmet/package-lock.json b/extensions/emmet/package-lock.json
+index e225308e6d7..b987db3f05e 100644
+--- a/extensions/emmet/package-lock.json
++++ b/extensions/emmet/package-lock.json
+@@ -9,7 +9,7 @@
+       "version": "1.0.0",
+       "license": "MIT",
+       "dependencies": {
+-        "@emmetio/css-parser": "ramya-rao-a/css-parser#vscode",
++        "@emmetio/css-parser": "https://github.com/ramya-rao-a/css-parser/tarball/370c480ac103bd17c7bcfb34bf5d577dc40d3660",
+         "@emmetio/html-matcher": "^0.3.3",
+         "@emmetio/math-expression": "^1.0.5",
+         "@vscode/emmet-helper": "^2.8.8",
+@@ -41,7 +41,9 @@
+     },
+     "node_modules/@emmetio/css-parser": {
+       "version": "0.4.0",
+-      "resolved": "git+ssh://git@github.com/ramya-rao-a/css-parser.git#370c480ac103bd17c7bcfb34bf5d577dc40d3660",
++      "resolved": "https://github.com/ramya-rao-a/css-parser/tarball/370c480ac103bd17c7bcfb34bf5d577dc40d3660",
++      "integrity": "sha512-dYkDEiBYU6kAT6FMOUEZM5QsIOvOJ4zVC5IYTRDizfhEuAptmf+tXSaGmJSRy4HEgqITT9Af7FZxbskdg6E2xg==",
++      "license": "MIT",
+       "dependencies": {
+         "@emmetio/stream-reader": "^2.2.0",
+         "@emmetio/stream-reader-utils": "^0.1.0"
+diff --git a/extensions/emmet/package.json b/extensions/emmet/package.json
+index 5b5d3748f87..098c73d9677 100644
+--- a/extensions/emmet/package.json
++++ b/extensions/emmet/package.json
+@@ -482,7 +482,7 @@
+     "@types/node": "22.x"
+   },
+   "dependencies": {
+-    "@emmetio/css-parser": "ramya-rao-a/css-parser#vscode",
++    "@emmetio/css-parser": "https://github.com/ramya-rao-a/css-parser/tarball/370c480ac103bd17c7bcfb34bf5d577dc40d3660",
+     "@emmetio/html-matcher": "^0.3.3",
+     "@emmetio/math-expression": "^1.0.5",
+     "@vscode/emmet-helper": "^2.8.8",
diff --git a/pkgs/by-name/co/code-oss/patches/git-config.patch b/pkgs/by-name/co/code-oss/patches/git-config.patch
new file mode 100644
index 000000000000..3dd1b81cb0d3
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/git-config.patch
@@ -0,0 +1,14 @@
+diff --git a/build/npm/postinstall.js b/build/npm/postinstall.js
+index 1033e4ecf68..a66b28cfb9c 100644
+--- a/build/npm/postinstall.js
++++ b/build/npm/postinstall.js
+@@ -176,5 +176,7 @@ for (let dir of dirs) {
+ 	npmInstall(dir, opts);
+ }
+ 
+-cp.execSync('git config pull.rebase merges');
+-cp.execSync('git config blame.ignoreRevsFile .git-blame-ignore-revs');
++if (fs.existsSync(path.join(root, '.git'))) {
++	cp.execSync('git config pull.rebase merges');
++	cp.execSync('git config blame.ignoreRevsFile .git-blame-ignore-revs');
++}
diff --git a/pkgs/by-name/co/code-oss/patches/node-gyp.patch b/pkgs/by-name/co/code-oss/patches/node-gyp.patch
new file mode 100644
index 000000000000..c0711c7bafbf
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/node-gyp.patch
@@ -0,0 +1,978 @@
+diff --git a/package-lock.json b/package-lock.json
+index 52d750a75c3..321c7c26a62 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -135,6 +135,7 @@
+         "mocha": "^10.8.2",
+         "mocha-junit-reporter": "^2.2.1",
+         "mocha-multi-reporters": "^1.5.1",
++        "node-gyp": "^11.4.2",
+         "npm-run-all": "^4.1.5",
+         "os-browserify": "^0.3.0",
+         "p-all": "^1.0.0",
+@@ -1248,6 +1249,29 @@
+         "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
+       }
+     },
++    "node_modules/@isaacs/fs-minipass": {
++      "version": "4.0.1",
++      "resolved": "https://registry.npmjs.org/@isaacs/fs-minipass/-/fs-minipass-4.0.1.tgz",
++      "integrity": "sha512-wgm9Ehl2jpeqP3zw/7mo3kRHFp5MEDhqAdwy1fTGkHAwnkGOVsgpvQhL8B5n1qlb01jV3n/bI0ZfZp5lWA1k4w==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^7.0.4"
++      },
++      "engines": {
++        "node": ">=18.0.0"
++      }
++    },
++    "node_modules/@isaacs/fs-minipass/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
+     "node_modules/@istanbuljs/schema": {
+       "version": "0.1.3",
+       "resolved": "https://registry.npmjs.org/@istanbuljs/schema/-/schema-0.1.3.tgz",
+@@ -1454,6 +1478,43 @@
+         "node": ">= 8"
+       }
+     },
++    "node_modules/@npmcli/agent": {
++      "version": "3.0.0",
++      "resolved": "https://registry.npmjs.org/@npmcli/agent/-/agent-3.0.0.tgz",
++      "integrity": "sha512-S79NdEgDQd/NGCay6TCoVzXSj74skRZIKJcpJjC5lOq34SZzyI6MqtiiWoiVWoVrTcGjNeC4ipbh1VIHlpfF5Q==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "agent-base": "^7.1.0",
++        "http-proxy-agent": "^7.0.0",
++        "https-proxy-agent": "^7.0.1",
++        "lru-cache": "^10.0.1",
++        "socks-proxy-agent": "^8.0.3"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/@npmcli/agent/node_modules/lru-cache": {
++      "version": "10.4.3",
++      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-10.4.3.tgz",
++      "integrity": "sha512-JNAzZcXrCt42VGLuYz0zfAzDfAvJWW6AfYlDBQyDV5DClI2m5sAmK+OIO7s59XfsRsWHp02jAJrRadPRGTt6SQ==",
++      "dev": true,
++      "license": "ISC"
++    },
++    "node_modules/@npmcli/fs": {
++      "version": "4.0.0",
++      "resolved": "https://registry.npmjs.org/@npmcli/fs/-/fs-4.0.0.tgz",
++      "integrity": "sha512-/xGlezI6xfGO9NwuJlnwz/K14qD1kCSAGtacBHnGzeAIuJGazcp45KP5NuyARXoKb7cwulAGWVsbeSxdG/cb0Q==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "semver": "^7.3.5"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
+     "node_modules/@octokit/auth-token": {
+       "version": "6.0.0",
+       "resolved": "https://registry.npmjs.org/@octokit/auth-token/-/auth-token-6.0.0.tgz",
+@@ -4987,6 +5048,203 @@
+         "node": ">=14.14.0"
+       }
+     },
++    "node_modules/cacache": {
++      "version": "19.0.1",
++      "resolved": "https://registry.npmjs.org/cacache/-/cacache-19.0.1.tgz",
++      "integrity": "sha512-hdsUxulXCi5STId78vRVYEtDAjq99ICAUktLTeTYsLoTE6Z8dS0c8pWNCxwdrk9YfJeobDZc2Y186hD/5ZQgFQ==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "@npmcli/fs": "^4.0.0",
++        "fs-minipass": "^3.0.0",
++        "glob": "^10.2.2",
++        "lru-cache": "^10.0.1",
++        "minipass": "^7.0.3",
++        "minipass-collect": "^2.0.1",
++        "minipass-flush": "^1.0.5",
++        "minipass-pipeline": "^1.2.4",
++        "p-map": "^7.0.2",
++        "ssri": "^12.0.0",
++        "tar": "^7.4.3",
++        "unique-filename": "^4.0.0"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/cacache/node_modules/brace-expansion": {
++      "version": "2.0.2",
++      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.2.tgz",
++      "integrity": "sha512-Jt0vHyM+jmUBqojB7E1NIYadt0vI0Qxjxd2TErW94wDz+E2LAm5vKMXXwg6ZZBTHPuUlDgQHKXvjGBdfcF1ZDQ==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "balanced-match": "^1.0.0"
++      }
++    },
++    "node_modules/cacache/node_modules/chownr": {
++      "version": "3.0.0",
++      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
++      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g==",
++      "dev": true,
++      "license": "BlueOak-1.0.0",
++      "engines": {
++        "node": ">=18"
++      }
++    },
++    "node_modules/cacache/node_modules/fs-minipass": {
++      "version": "3.0.3",
++      "resolved": "https://registry.npmjs.org/fs-minipass/-/fs-minipass-3.0.3.tgz",
++      "integrity": "sha512-XUBA9XClHbnJWSfBzjkm6RvPsyg3sryZt06BEQoXcF7EK/xpGaQYJgQKDJSUH5SGZ76Y7pFx1QBnXz09rU5Fbw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^7.0.3"
++      },
++      "engines": {
++        "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
++      }
++    },
++    "node_modules/cacache/node_modules/glob": {
++      "version": "10.4.5",
++      "resolved": "https://registry.npmjs.org/glob/-/glob-10.4.5.tgz",
++      "integrity": "sha512-7Bv8RF0k6xjo7d4A/PxYLbUCfb6c+Vpd2/mB2yRDlew7Jb5hEXiCD9ibfO7wpk8i4sevK6DFny9h7EYbM3/sHg==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "foreground-child": "^3.1.0",
++        "jackspeak": "^3.1.2",
++        "minimatch": "^9.0.4",
++        "minipass": "^7.1.2",
++        "package-json-from-dist": "^1.0.0",
++        "path-scurry": "^1.11.1"
++      },
++      "bin": {
++        "glob": "dist/esm/bin.mjs"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/isaacs"
++      }
++    },
++    "node_modules/cacache/node_modules/jackspeak": {
++      "version": "3.4.3",
++      "resolved": "https://registry.npmjs.org/jackspeak/-/jackspeak-3.4.3.tgz",
++      "integrity": "sha512-OGlZQpz2yfahA/Rd1Y8Cd9SIEsqvXkLVoSw/cgwhnhFMDbsQFeZYoJJ7bIZBS9BcamUW96asq/npPWugM+RQBw==",
++      "dev": true,
++      "license": "BlueOak-1.0.0",
++      "dependencies": {
++        "@isaacs/cliui": "^8.0.2"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/isaacs"
++      },
++      "optionalDependencies": {
++        "@pkgjs/parseargs": "^0.11.0"
++      }
++    },
++    "node_modules/cacache/node_modules/lru-cache": {
++      "version": "10.4.3",
++      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-10.4.3.tgz",
++      "integrity": "sha512-JNAzZcXrCt42VGLuYz0zfAzDfAvJWW6AfYlDBQyDV5DClI2m5sAmK+OIO7s59XfsRsWHp02jAJrRadPRGTt6SQ==",
++      "dev": true,
++      "license": "ISC"
++    },
++    "node_modules/cacache/node_modules/minimatch": {
++      "version": "9.0.5",
++      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.5.tgz",
++      "integrity": "sha512-G6T0ZX48xgozx7587koeX9Ys2NYy6Gmv//P89sEte9V9whIapMNF4idKxnW2QtCcLiTWlb/wfCabAtAFWhhBow==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "brace-expansion": "^2.0.1"
++      },
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/isaacs"
++      }
++    },
++    "node_modules/cacache/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
++    "node_modules/cacache/node_modules/minizlib": {
++      "version": "3.0.2",
++      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.0.2.tgz",
++      "integrity": "sha512-oG62iEk+CYt5Xj2YqI5Xi9xWUeZhDI8jjQmC5oThVH5JGCTgIjr7ciJDzC7MBzYd//WvR1OTmP5Q38Q8ShQtVA==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "minipass": "^7.1.2"
++      },
++      "engines": {
++        "node": ">= 18"
++      }
++    },
++    "node_modules/cacache/node_modules/mkdirp": {
++      "version": "3.0.1",
++      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-3.0.1.tgz",
++      "integrity": "sha512-+NsyUUAZDmo6YVHzL/stxSu3t9YS1iljliy3BSDrXJ/dkn1KYdmtZODGGjLcc9XLgVVpH4KshHB8XmZgMhaBXg==",
++      "dev": true,
++      "license": "MIT",
++      "bin": {
++        "mkdirp": "dist/cjs/src/bin.js"
++      },
++      "engines": {
++        "node": ">=10"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/isaacs"
++      }
++    },
++    "node_modules/cacache/node_modules/p-map": {
++      "version": "7.0.3",
++      "resolved": "https://registry.npmjs.org/p-map/-/p-map-7.0.3.tgz",
++      "integrity": "sha512-VkndIv2fIB99swvQoA65bm+fsmt6UNdGeIB0oxBs+WhAhdh08QA04JXpI7rbB9r08/nkbysKoya9rtDERYOYMA==",
++      "dev": true,
++      "license": "MIT",
++      "engines": {
++        "node": ">=18"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/sindresorhus"
++      }
++    },
++    "node_modules/cacache/node_modules/tar": {
++      "version": "7.4.3",
++      "resolved": "https://registry.npmjs.org/tar/-/tar-7.4.3.tgz",
++      "integrity": "sha512-5S7Va8hKfV7W5U6g3aYxXmlPoZVAwUMy9AOKyF2fVuZa2UD3qZjg578OrLRt8PcNN1PleVaL/5/yYATNL0ICUw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "@isaacs/fs-minipass": "^4.0.0",
++        "chownr": "^3.0.0",
++        "minipass": "^7.1.2",
++        "minizlib": "^3.0.1",
++        "mkdirp": "^3.0.1",
++        "yallist": "^5.0.0"
++      },
++      "engines": {
++        "node": ">=18"
++      }
++    },
++    "node_modules/cacache/node_modules/yallist": {
++      "version": "5.0.0",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
++      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw==",
++      "dev": true,
++      "license": "BlueOak-1.0.0",
++      "engines": {
++        "node": ">=18"
++      }
++    },
+     "node_modules/cache-base": {
+       "version": "1.0.1",
+       "resolved": "https://registry.npmjs.org/cache-base/-/cache-base-1.0.1.tgz",
+@@ -6652,6 +6910,17 @@
+         "node": ">= 0.8"
+       }
+     },
++    "node_modules/encoding": {
++      "version": "0.1.13",
++      "resolved": "https://registry.npmjs.org/encoding/-/encoding-0.1.13.tgz",
++      "integrity": "sha512-ETBauow1T35Y/WZMkio9jiM0Z5xjHHmJ4XmjZOq1l/dXz3lr2sRn87nJy20RupqSh1F2m3HHPSp8ShIPQJrJ3A==",
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "dependencies": {
++        "iconv-lite": "^0.6.2"
++      }
++    },
+     "node_modules/end-of-stream": {
+       "version": "1.4.4",
+       "resolved": "https://registry.npmjs.org/end-of-stream/-/end-of-stream-1.4.4.tgz",
+@@ -6707,6 +6976,13 @@
+         "node": ">=4"
+       }
+     },
++    "node_modules/err-code": {
++      "version": "2.0.3",
++      "resolved": "https://registry.npmjs.org/err-code/-/err-code-2.0.3.tgz",
++      "integrity": "sha512-2bmlRpNKBxT/CRmPOlyISQpNj+qSeYvcym/uT0Jx2bMOlKLtSy1ZmLuVxSEKKyor/N5yhvp/ZiG1oE3DEYMSFA==",
++      "dev": true,
++      "license": "MIT"
++    },
+     "node_modules/errno": {
+       "version": "0.1.8",
+       "resolved": "https://registry.npmjs.org/errno/-/errno-0.1.8.tgz",
+@@ -7336,6 +7612,13 @@
+         "node": ">=0.10.0"
+       }
+     },
++    "node_modules/exponential-backoff": {
++      "version": "3.1.2",
++      "resolved": "https://registry.npmjs.org/exponential-backoff/-/exponential-backoff-3.1.2.tgz",
++      "integrity": "sha512-8QxYTVXUkuy7fIIoitQkPwGonB8F3Zj8eEO8Sqg9Zv/bkI7RJAzowee4gr81Hak/dUTpA2Z7VfQgoijjPNlUZA==",
++      "dev": true,
++      "license": "Apache-2.0"
++    },
+     "node_modules/ext": {
+       "version": "1.4.0",
+       "resolved": "https://registry.npmjs.org/ext/-/ext-1.4.0.tgz",
+@@ -7547,6 +7830,24 @@
+         "pend": "~1.2.0"
+       }
+     },
++    "node_modules/fdir": {
++      "version": "6.5.0",
++      "resolved": "https://registry.npmjs.org/fdir/-/fdir-6.5.0.tgz",
++      "integrity": "sha512-tIbYtZbucOs0BRGqPJkshJUYdL+SDH7dVM8gjy+ERp3WAUjLEFJE+02kanyHtwjWOnwrKYBiwAmM0p4kLJAnXg==",
++      "dev": true,
++      "license": "MIT",
++      "engines": {
++        "node": ">=12.0.0"
++      },
++      "peerDependencies": {
++        "picomatch": "^3 || ^4"
++      },
++      "peerDependenciesMeta": {
++        "picomatch": {
++          "optional": true
++        }
++      }
++    },
+     "node_modules/file-entry-cache": {
+       "version": "8.0.0",
+       "resolved": "https://registry.npmjs.org/file-entry-cache/-/file-entry-cache-8.0.0.tgz",
+@@ -10590,6 +10891,20 @@
+         "node": ">=0.8.0"
+       }
+     },
++    "node_modules/iconv-lite": {
++      "version": "0.6.3",
++      "resolved": "https://registry.npmjs.org/iconv-lite/-/iconv-lite-0.6.3.tgz",
++      "integrity": "sha512-4fCk79wshMdzMp2rH06qWrJE4iolqLhCUH+OiuIgU++RB0+94NlDL81atO7GX55uUKueo0txHNtvEyI6D7WdMw==",
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "dependencies": {
++        "safer-buffer": ">= 2.1.2 < 3.0.0"
++      },
++      "engines": {
++        "node": ">=0.10.0"
++      }
++    },
+     "node_modules/icss-utils": {
+       "version": "5.1.0",
+       "resolved": "https://registry.npmjs.org/icss-utils/-/icss-utils-5.1.0.tgz",
+@@ -12159,6 +12474,49 @@
+       "integrity": "sha512-s8UhlNe7vPKomQhC1qFelMokr/Sc3AgNbso3n74mVPA5LTZwkB9NlXf4XPamLxJE8h0gh73rM94xvwRT2CVInw==",
+       "dev": true
+     },
++    "node_modules/make-fetch-happen": {
++      "version": "14.0.3",
++      "resolved": "https://registry.npmjs.org/make-fetch-happen/-/make-fetch-happen-14.0.3.tgz",
++      "integrity": "sha512-QMjGbFTP0blj97EeidG5hk/QhKQ3T4ICckQGLgz38QF7Vgbk6e6FTARN8KhKxyBbWn8R0HU+bnw8aSoFPD4qtQ==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "@npmcli/agent": "^3.0.0",
++        "cacache": "^19.0.1",
++        "http-cache-semantics": "^4.1.1",
++        "minipass": "^7.0.2",
++        "minipass-fetch": "^4.0.0",
++        "minipass-flush": "^1.0.5",
++        "minipass-pipeline": "^1.2.4",
++        "negotiator": "^1.0.0",
++        "proc-log": "^5.0.0",
++        "promise-retry": "^2.0.1",
++        "ssri": "^12.0.0"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/make-fetch-happen/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
++    "node_modules/make-fetch-happen/node_modules/negotiator": {
++      "version": "1.0.0",
++      "resolved": "https://registry.npmjs.org/negotiator/-/negotiator-1.0.0.tgz",
++      "integrity": "sha512-8Ofs/AUQh8MaEcrlq5xOX0CQ9ypTF5dl78mjlMNfOK08fzpgTHQRQPBxcPlEtIw0yRpws+Zo/3r+5WRby7u3Gg==",
++      "dev": true,
++      "license": "MIT",
++      "engines": {
++        "node": ">= 0.6"
++      }
++    },
+     "node_modules/make-iterator": {
+       "version": "1.0.1",
+       "resolved": "https://registry.npmjs.org/make-iterator/-/make-iterator-1.0.1.tgz",
+@@ -12635,25 +12993,188 @@
+         "node": ">=8"
+       }
+     },
+-    "node_modules/minizlib": {
+-      "version": "2.1.2",
+-      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-2.1.2.tgz",
+-      "integrity": "sha512-bAxsR8BVfj60DWXHE3u30oHzfl4G7khkSuPW+qvpd7jFRHm7dLxOjUk1EHACJ/hxLY8phGJ0YhYHZo7jil7Qdg==",
++    "node_modules/minipass-collect": {
++      "version": "2.0.1",
++      "resolved": "https://registry.npmjs.org/minipass-collect/-/minipass-collect-2.0.1.tgz",
++      "integrity": "sha512-D7V8PO9oaz7PWGLbCACuI1qEOsq7UKfLotx/C0Aet43fCUB/wfQ7DYeq2oR/svFJGYDHPr38SHATeaj/ZoKHKw==",
++      "dev": true,
++      "license": "ISC",
+       "dependencies": {
+-        "minipass": "^3.0.0",
+-        "yallist": "^4.0.0"
++        "minipass": "^7.0.3"
+       },
+       "engines": {
+-        "node": ">= 8"
++        "node": ">=16 || 14 >=14.17"
+       }
+     },
+-    "node_modules/minizlib/node_modules/minipass": {
+-      "version": "3.1.3",
+-      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.1.3.tgz",
+-      "integrity": "sha512-Mgd2GdMVzY+x3IJ+oHnVM+KG3lA5c8tnabyJKmHSaG2kAGpudxuOf8ToDkhumF7UzME7DecbQE9uOZhNm7PuJg==",
+-      "dependencies": {
+-        "yallist": "^4.0.0"
+-      },
++    "node_modules/minipass-collect/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
++    "node_modules/minipass-fetch": {
++      "version": "4.0.1",
++      "resolved": "https://registry.npmjs.org/minipass-fetch/-/minipass-fetch-4.0.1.tgz",
++      "integrity": "sha512-j7U11C5HXigVuutxebFadoYBbd7VSdZWggSe64NVdvWNBqGAiXPL2QVCehjmw7lY1oF9gOllYbORh+hiNgfPgQ==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "minipass": "^7.0.3",
++        "minipass-sized": "^1.0.3",
++        "minizlib": "^3.0.1"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      },
++      "optionalDependencies": {
++        "encoding": "^0.1.13"
++      }
++    },
++    "node_modules/minipass-fetch/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
++    "node_modules/minipass-fetch/node_modules/minizlib": {
++      "version": "3.0.2",
++      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.0.2.tgz",
++      "integrity": "sha512-oG62iEk+CYt5Xj2YqI5Xi9xWUeZhDI8jjQmC5oThVH5JGCTgIjr7ciJDzC7MBzYd//WvR1OTmP5Q38Q8ShQtVA==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "minipass": "^7.1.2"
++      },
++      "engines": {
++        "node": ">= 18"
++      }
++    },
++    "node_modules/minipass-flush": {
++      "version": "1.0.5",
++      "resolved": "https://registry.npmjs.org/minipass-flush/-/minipass-flush-1.0.5.tgz",
++      "integrity": "sha512-JmQSYYpPUqX5Jyn1mXaRwOda1uQ8HP5KAT/oDSLCzt1BYRhQU0/hDtsB1ufZfEEzMZ9aAVmsBw8+FWsIXlClWw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^3.0.0"
++      },
++      "engines": {
++        "node": ">= 8"
++      }
++    },
++    "node_modules/minipass-flush/node_modules/minipass": {
++      "version": "3.3.6",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
++      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "yallist": "^4.0.0"
++      },
++      "engines": {
++        "node": ">=8"
++      }
++    },
++    "node_modules/minipass-flush/node_modules/yallist": {
++      "version": "4.0.0",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==",
++      "dev": true,
++      "license": "ISC"
++    },
++    "node_modules/minipass-pipeline": {
++      "version": "1.2.4",
++      "resolved": "https://registry.npmjs.org/minipass-pipeline/-/minipass-pipeline-1.2.4.tgz",
++      "integrity": "sha512-xuIq7cIOt09RPRJ19gdi4b+RiNvDFYe5JH+ggNvBqGqpQXcru3PcRmOZuHBKWK1Txf9+cQ+HMVN4d6z46LZP7A==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^3.0.0"
++      },
++      "engines": {
++        "node": ">=8"
++      }
++    },
++    "node_modules/minipass-pipeline/node_modules/minipass": {
++      "version": "3.3.6",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
++      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "yallist": "^4.0.0"
++      },
++      "engines": {
++        "node": ">=8"
++      }
++    },
++    "node_modules/minipass-pipeline/node_modules/yallist": {
++      "version": "4.0.0",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==",
++      "dev": true,
++      "license": "ISC"
++    },
++    "node_modules/minipass-sized": {
++      "version": "1.0.3",
++      "resolved": "https://registry.npmjs.org/minipass-sized/-/minipass-sized-1.0.3.tgz",
++      "integrity": "sha512-MbkQQ2CTiBMlA2Dm/5cY+9SWFEN8pzzOXi6rlM5Xxq0Yqbda5ZQy9sU75a673FE9ZK0Zsbr6Y5iP6u9nktfg2g==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^3.0.0"
++      },
++      "engines": {
++        "node": ">=8"
++      }
++    },
++    "node_modules/minipass-sized/node_modules/minipass": {
++      "version": "3.3.6",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
++      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "yallist": "^4.0.0"
++      },
++      "engines": {
++        "node": ">=8"
++      }
++    },
++    "node_modules/minipass-sized/node_modules/yallist": {
++      "version": "4.0.0",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==",
++      "dev": true,
++      "license": "ISC"
++    },
++    "node_modules/minizlib": {
++      "version": "2.1.2",
++      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-2.1.2.tgz",
++      "integrity": "sha512-bAxsR8BVfj60DWXHE3u30oHzfl4G7khkSuPW+qvpd7jFRHm7dLxOjUk1EHACJ/hxLY8phGJ0YhYHZo7jil7Qdg==",
++      "dependencies": {
++        "minipass": "^3.0.0",
++        "yallist": "^4.0.0"
++      },
++      "engines": {
++        "node": ">= 8"
++      }
++    },
++    "node_modules/minizlib/node_modules/minipass": {
++      "version": "3.1.3",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.1.3.tgz",
++      "integrity": "sha512-Mgd2GdMVzY+x3IJ+oHnVM+KG3lA5c8tnabyJKmHSaG2kAGpudxuOf8ToDkhumF7UzME7DecbQE9uOZhNm7PuJg==",
++      "dependencies": {
++        "yallist": "^4.0.0"
++      },
+       "engines": {
+         "node": ">=8"
+       }
+@@ -13179,6 +13700,160 @@
+         }
+       }
+     },
++    "node_modules/node-gyp": {
++      "version": "11.4.2",
++      "resolved": "https://registry.npmjs.org/node-gyp/-/node-gyp-11.4.2.tgz",
++      "integrity": "sha512-3gD+6zsrLQH7DyYOUIutaauuXrcyxeTPyQuZQCQoNPZMHMMS5m4y0xclNpvYzoK3VNzuyxT6eF4mkIL4WSZ1eQ==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "env-paths": "^2.2.0",
++        "exponential-backoff": "^3.1.1",
++        "graceful-fs": "^4.2.6",
++        "make-fetch-happen": "^14.0.3",
++        "nopt": "^8.0.0",
++        "proc-log": "^5.0.0",
++        "semver": "^7.3.5",
++        "tar": "^7.4.3",
++        "tinyglobby": "^0.2.12",
++        "which": "^5.0.0"
++      },
++      "bin": {
++        "node-gyp": "bin/node-gyp.js"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/node-gyp/node_modules/abbrev": {
++      "version": "3.0.1",
++      "resolved": "https://registry.npmjs.org/abbrev/-/abbrev-3.0.1.tgz",
++      "integrity": "sha512-AO2ac6pjRB3SJmGJo+v5/aK6Omggp6fsLrs6wN9bd35ulu4cCwaAU9+7ZhXjeqHVkaHThLuzH0nZr0YpCDhygg==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/node-gyp/node_modules/chownr": {
++      "version": "3.0.0",
++      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
++      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g==",
++      "dev": true,
++      "license": "BlueOak-1.0.0",
++      "engines": {
++        "node": ">=18"
++      }
++    },
++    "node_modules/node-gyp/node_modules/isexe": {
++      "version": "3.1.1",
++      "resolved": "https://registry.npmjs.org/isexe/-/isexe-3.1.1.tgz",
++      "integrity": "sha512-LpB/54B+/2J5hqQ7imZHfdU31OlgQqx7ZicVlkm9kzg9/w8GKLEcFfJl/t7DCEDueOyBAD6zCCwTO6Fzs0NoEQ==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16"
++      }
++    },
++    "node_modules/node-gyp/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
++    "node_modules/node-gyp/node_modules/minizlib": {
++      "version": "3.0.2",
++      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.0.2.tgz",
++      "integrity": "sha512-oG62iEk+CYt5Xj2YqI5Xi9xWUeZhDI8jjQmC5oThVH5JGCTgIjr7ciJDzC7MBzYd//WvR1OTmP5Q38Q8ShQtVA==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "minipass": "^7.1.2"
++      },
++      "engines": {
++        "node": ">= 18"
++      }
++    },
++    "node_modules/node-gyp/node_modules/mkdirp": {
++      "version": "3.0.1",
++      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-3.0.1.tgz",
++      "integrity": "sha512-+NsyUUAZDmo6YVHzL/stxSu3t9YS1iljliy3BSDrXJ/dkn1KYdmtZODGGjLcc9XLgVVpH4KshHB8XmZgMhaBXg==",
++      "dev": true,
++      "license": "MIT",
++      "bin": {
++        "mkdirp": "dist/cjs/src/bin.js"
++      },
++      "engines": {
++        "node": ">=10"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/isaacs"
++      }
++    },
++    "node_modules/node-gyp/node_modules/nopt": {
++      "version": "8.1.0",
++      "resolved": "https://registry.npmjs.org/nopt/-/nopt-8.1.0.tgz",
++      "integrity": "sha512-ieGu42u/Qsa4TFktmaKEwM6MQH0pOWnaB3htzh0JRtx84+Mebc0cbZYN5bC+6WTZ4+77xrL9Pn5m7CV6VIkV7A==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "abbrev": "^3.0.0"
++      },
++      "bin": {
++        "nopt": "bin/nopt.js"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/node-gyp/node_modules/tar": {
++      "version": "7.4.3",
++      "resolved": "https://registry.npmjs.org/tar/-/tar-7.4.3.tgz",
++      "integrity": "sha512-5S7Va8hKfV7W5U6g3aYxXmlPoZVAwUMy9AOKyF2fVuZa2UD3qZjg578OrLRt8PcNN1PleVaL/5/yYATNL0ICUw==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "@isaacs/fs-minipass": "^4.0.0",
++        "chownr": "^3.0.0",
++        "minipass": "^7.1.2",
++        "minizlib": "^3.0.1",
++        "mkdirp": "^3.0.1",
++        "yallist": "^5.0.0"
++      },
++      "engines": {
++        "node": ">=18"
++      }
++    },
++    "node_modules/node-gyp/node_modules/which": {
++      "version": "5.0.0",
++      "resolved": "https://registry.npmjs.org/which/-/which-5.0.0.tgz",
++      "integrity": "sha512-JEdGzHwwkrbWoGOlIHqQ5gtprKGOenpDHpxE9zVR1bWbOtYRyPPHMe9FaP6x61CmNaTThSkb0DAJte5jD+DmzQ==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "isexe": "^3.1.1"
++      },
++      "bin": {
++        "node-which": "bin/which.js"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/node-gyp/node_modules/yallist": {
++      "version": "5.0.0",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
++      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw==",
++      "dev": true,
++      "license": "BlueOak-1.0.0",
++      "engines": {
++        "node": ">=18"
++      }
++    },
+     "node_modules/node-html-markdown": {
+       "version": "1.3.0",
+       "resolved": "https://registry.npmjs.org/node-html-markdown/-/node-html-markdown-1.3.0.tgz",
+@@ -14665,6 +15340,16 @@
+         "node": ">= 0.8"
+       }
+     },
++    "node_modules/proc-log": {
++      "version": "5.0.0",
++      "resolved": "https://registry.npmjs.org/proc-log/-/proc-log-5.0.0.tgz",
++      "integrity": "sha512-Azwzvl90HaF0aCz1JrDdXQykFakSSNPaPoiZ9fm5qJIMHioDZEi7OAdRwSm6rSoPtY3Qutnm3L7ogmg3dc+wbQ==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
+     "node_modules/process": {
+       "version": "0.11.10",
+       "resolved": "https://registry.npmjs.org/process/-/process-0.11.10.tgz",
+@@ -14689,6 +15374,20 @@
+         "node": ">=0.4.0"
+       }
+     },
++    "node_modules/promise-retry": {
++      "version": "2.0.1",
++      "resolved": "https://registry.npmjs.org/promise-retry/-/promise-retry-2.0.1.tgz",
++      "integrity": "sha512-y+WKFlBR8BGXnsNlIHFGPZmyDf3DFMoLhaflAnyZgV6rG6xu+JwesTo2Q9R6XwYmtmwAFCkAk3e35jEdoeh/3g==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "err-code": "^2.0.2",
++        "retry": "^0.12.0"
++      },
++      "engines": {
++        "node": ">=10"
++      }
++    },
+     "node_modules/promise-stream-reader": {
+       "version": "1.0.1",
+       "resolved": "https://registry.npmjs.org/promise-stream-reader/-/promise-stream-reader-1.0.1.tgz",
+@@ -15400,6 +16099,16 @@
+         "node": ">=0.12"
+       }
+     },
++    "node_modules/retry": {
++      "version": "0.12.0",
++      "resolved": "https://registry.npmjs.org/retry/-/retry-0.12.0.tgz",
++      "integrity": "sha512-9LkiTwjUh6rT555DtE9rTX+BKByPfrMzEAtnlEtdEwr3Nkffwiihqe2bWADg+OQRjt9gl6ICdmB/ZFDCGAtSow==",
++      "dev": true,
++      "license": "MIT",
++      "engines": {
++        "node": ">= 4"
++      }
++    },
+     "node_modules/reusify": {
+       "version": "1.0.4",
+       "resolved": "https://registry.npmjs.org/reusify/-/reusify-1.0.4.tgz",
+@@ -15508,6 +16217,14 @@
+         "ret": "~0.1.10"
+       }
+     },
++    "node_modules/safer-buffer": {
++      "version": "2.1.2",
++      "resolved": "https://registry.npmjs.org/safer-buffer/-/safer-buffer-2.1.2.tgz",
++      "integrity": "sha512-YZo3K82SD7Riyi0E1EQPojLz7kpepnSQI9IyPbHHg1XXXevb5dJI7tpyN2ADxGcQbHG7vcyRHk0cbwqcQriUtg==",
++      "dev": true,
++      "license": "MIT",
++      "optional": true
++    },
+     "node_modules/sax": {
+       "version": "1.2.4",
+       "resolved": "https://registry.npmjs.org/sax/-/sax-1.2.4.tgz",
+@@ -16261,6 +16978,29 @@
+       "resolved": "https://registry.npmjs.org/sprintf-js/-/sprintf-js-1.1.3.tgz",
+       "integrity": "sha512-Oo+0REFV59/rz3gfJNKQiBlwfHaSESl1pcGyABQsnnIfWOFt6JNj5gCog2U6MLZ//IGYD+nA8nI+mTShREReaA=="
+     },
++    "node_modules/ssri": {
++      "version": "12.0.0",
++      "resolved": "https://registry.npmjs.org/ssri/-/ssri-12.0.0.tgz",
++      "integrity": "sha512-S7iGNosepx9RadX82oimUkvr0Ct7IjJbEbs4mJcTxst8um95J3sDYU1RBEOvdu6oL1Wek2ODI5i4MAw+dZ6cAQ==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "minipass": "^7.0.3"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/ssri/node_modules/minipass": {
++      "version": "7.1.2",
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
++      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
++      "dev": true,
++      "license": "ISC",
++      "engines": {
++        "node": ">=16 || 14 >=14.17"
++      }
++    },
+     "node_modules/stable": {
+       "version": "0.1.8",
+       "resolved": "https://registry.npmjs.org/stable/-/stable-0.1.8.tgz",
+@@ -17158,6 +17898,36 @@
+       "integrity": "sha512-pkY1fj1cKHb2seWDy0B16HeWyczlJA9/WW3u3c4z/NiWDsO3DOU5D7nhTLE9CF0yXv/QZFY7sEJmj24dK+Rrqw==",
+       "license": "MIT"
+     },
++    "node_modules/tinyglobby": {
++      "version": "0.2.15",
++      "resolved": "https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.15.tgz",
++      "integrity": "sha512-j2Zq4NyQYG5XMST4cbs02Ak8iJUdxRM0XI5QyxXuZOzKOINmWurp3smXu3y5wDcJrptwpSjgXHzIQxR0omXljQ==",
++      "dev": true,
++      "license": "MIT",
++      "dependencies": {
++        "fdir": "^6.5.0",
++        "picomatch": "^4.0.3"
++      },
++      "engines": {
++        "node": ">=12.0.0"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/SuperchupuDev"
++      }
++    },
++    "node_modules/tinyglobby/node_modules/picomatch": {
++      "version": "4.0.3",
++      "resolved": "https://registry.npmjs.org/picomatch/-/picomatch-4.0.3.tgz",
++      "integrity": "sha512-5gTmgEY/sqK6gFXLIsQNH19lWb4ebPDLA4SdLP7dsWkIXHWlG66oPuVvXSGFPppYZz8ZDZq0dYYrbHfBCVUb1Q==",
++      "dev": true,
++      "license": "MIT",
++      "engines": {
++        "node": ">=12"
++      },
++      "funding": {
++        "url": "https://github.com/sponsors/jonschlinkert"
++      }
++    },
+     "node_modules/to-absolute-glob": {
+       "version": "2.0.2",
+       "resolved": "https://registry.npmjs.org/to-absolute-glob/-/to-absolute-glob-2.0.2.tgz",
+@@ -17690,6 +18460,32 @@
+         "node": ">=0.10.0"
+       }
+     },
++    "node_modules/unique-filename": {
++      "version": "4.0.0",
++      "resolved": "https://registry.npmjs.org/unique-filename/-/unique-filename-4.0.0.tgz",
++      "integrity": "sha512-XSnEewXmQ+veP7xX2dS5Q4yZAvO40cBN2MWkJ7D/6sW4Dg6wYBNwM1Vrnz1FhH5AdeLIlUXRI9e28z1YZi71NQ==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "unique-slug": "^5.0.0"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
++    "node_modules/unique-slug": {
++      "version": "5.0.0",
++      "resolved": "https://registry.npmjs.org/unique-slug/-/unique-slug-5.0.0.tgz",
++      "integrity": "sha512-9OdaqO5kwqR+1kVgHAhsp5vPNU0hnxRa26rBFNfNgM7M6pNtgzeBn3s/xbyCQL3dcjzOatcef6UUHpB/6MaETg==",
++      "dev": true,
++      "license": "ISC",
++      "dependencies": {
++        "imurmurhash": "^0.1.4"
++      },
++      "engines": {
++        "node": "^18.17.0 || >=20.5.0"
++      }
++    },
+     "node_modules/unique-stream": {
+       "version": "2.3.1",
+       "resolved": "https://registry.npmjs.org/unique-stream/-/unique-stream-2.3.1.tgz",
+diff --git a/package.json b/package.json
+index 49249fb0986..a35684add4a 100644
+--- a/package.json
++++ b/package.json
+@@ -195,6 +195,7 @@
+     "mocha": "^10.8.2",
+     "mocha-junit-reporter": "^2.2.1",
+     "mocha-multi-reporters": "^1.5.1",
++    "node-gyp": "^11.4.2",
+     "npm-run-all": "^4.1.5",
+     "os-browserify": "^0.3.0",
+     "p-all": "^1.0.0",
diff --git a/pkgs/by-name/co/code-oss/patches/npm-install.patch b/pkgs/by-name/co/code-oss/patches/npm-install.patch
new file mode 100644
index 000000000000..89e36964cee4
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/patches/npm-install.patch
@@ -0,0 +1,14 @@
+diff --git a/build/npm/postinstall.js b/build/npm/postinstall.js
+index 1033e4ecf68..3d249125c92 100644
+--- a/build/npm/postinstall.js
++++ b/build/npm/postinstall.js
+@@ -58,6 +58,9 @@ function npmInstall(dir, opts) {
+ 		}
+ 		run('sudo', ['docker', 'run', '-e', 'GITHUB_TOKEN', '-v', `${process.env['VSCODE_HOST_MOUNT']}:/root/vscode`, '-v', `${process.env['VSCODE_HOST_MOUNT']}/.build/.netrc:/root/.netrc`, '-w', path.resolve('/root/vscode', dir), process.env['VSCODE_REMOTE_DEPENDENCIES_CONTAINER_NAME'], 'sh', '-c', `\"chown -R root:root ${path.resolve('/root/vscode', dir)} && npm i -g node-gyp-build && npm ci\"`], opts);
+ 		run('sudo', ['chown', '-R', `${userinfo.uid}:${userinfo.gid}`, `${path.resolve(root, dir)}`], opts);
++	} else if (process.env['npm_install_command']) {
++		log(dir, `Installing dependencies by ${process.env['npm_install_command']}`);
++		run(process.env['npm_install_command'], [], opts);
+ 	} else {
+ 		log(dir, 'Installing dependencies...');
+ 		run(npm, command.split(' '), opts);
diff --git a/pkgs/by-name/co/code-oss/update.sh b/pkgs/by-name/co/code-oss/update.sh
new file mode 100755
index 000000000000..3ec5047158ed
--- /dev/null
+++ b/pkgs/by-name/co/code-oss/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment --keep UPDATE_NIX_ATTR_PATH .#bash .#nix-update .#git .#curl .#nix .#jq .#findutils --command bash
+
+set -euxo pipefail
+
+nix-update "${UPDATE_NIX_ATTR_PATH}.src"
+
+curl "https://api.github.com/repos/microsoft/vscode/git/$(nix eval --raw .#code-oss.src.src.rev)" \
+  | jq .object.url \
+  | xargs curl \
+  | jq '{sha: .sha, committer: {date: .committer.date}}' \
+  > pkgs/by-name/co/code-oss/commit.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58207a8984a4..3388371d9e3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12123,6 +12123,10 @@ with pkgs;
     callPackage ../by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
       { };
 
+  code-oss = callPackage ../by-name/co/code-oss/package.nix {
+    vscode-generic = callPackage ../applications/editors/vscode/generic.nix;
+  };
+
   vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
   vscodium-fhs = vscodium.fhs;
   vscodium-fhsWithPackages = vscodium.fhsWithPackages;
