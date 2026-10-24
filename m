From: "0x4bs3nt" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zen-browser-unwrapped: init at 1.23.4b
Date: Sat, 24 Oct 2026 15:55:24 +0000
Message-ID: <578360.patch.6bc1b73d57e8@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360/commits/6bc1b73d57e8d3dbdfd011b642a9ee6d3acda3a3
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build Zen Browser from source using the shared Mozilla builder.
Add an update script and a NixOS browser integration test.

Built and tested on x86_64-linux. aarch64-linux evaluation passed,
but builds and runtime testing remain unverified.
Currently includes only en-US; upstream provides 41 locales.

https://github.com/zen-browser/desktop/releases/tag/1.23.4b

Assisted-by: Codex (GPT-6-Astra)
---
 nixos/tests/all-tests.nix                     |   6 +
 .../ze/zen-browser-unwrapped/package.nix      | 151 ++++++++++++++++++
 .../ze/zen-browser-unwrapped/update.sh        |  29 ++++
 pkgs/top-level/all-packages.nix               |   5 +
 4 files changed, 191 insertions(+)
 create mode 100644 pkgs/by-name/ze/zen-browser-unwrapped/package.nix
 create mode 100755 pkgs/by-name/ze/zen-browser-unwrapped/update.sh

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7e01294176f7..04e6de17f5bb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2079,6 +2079,12 @@ in
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zapret2 = runTest ./zapret2.nix;
+  zen-browser = runTest {
+    imports = [ ./firefox.nix ];
+    _module.args.firefoxPackage = pkgs.zen-browser.override {
+      extraPrefs = ''lockPref("zen.welcome-screen.seen", true);'';
+    };
+  };
   zenohd = runTest ./zenohd.nix;
   zerobyte = runTest ./zerobyte.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
new file mode 100644
index 000000000000..dd853aaadbcf
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  buildMozillaMach,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+  gitMinimal,
+  jq,
+  nixosTests,
+  nodejs_22,
+  pkg-config,
+  python3,
+  rustPlatform,
+  vips,
+}:
+
+let
+  version = "1.23.4b";
+  firefoxVersion = "158.0.1";
+
+  zenSource = fetchFromGitHub {
+    owner = "zen-browser";
+    repo = "desktop";
+    tag = version;
+    hash = "sha256-8hXSzjjCxDO/uLb2DgPYH8bgLXLjuM421FI7CD9fMU4=";
+  };
+
+  firefoxSource = fetchurl {
+    url = "mirror://mozilla/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.xz";
+    hash = "sha256-tb7/VfpzoppnSoZ9pZIvXXaZ9R41Hmu+RAX8xLpVqCQ=";
+  };
+
+  ffprefs = rustPlatform.buildRustPackage {
+    pname = "zen-browser-ffprefs";
+    inherit version;
+    src = zenSource;
+    sourceRoot = "source/tools/ffprefs";
+    cargoHash = "sha256-DZMwxeulQiIiSATU0MoyqiUMA0USZq6umhkr67hZH1Q=";
+  };
+
+  preparedSource = buildNpmPackage {
+    pname = "zen-browser-source";
+    inherit version;
+    src = zenSource;
+    nodejs = nodejs_22; # Matches upstream's .nvmrc.
+    npmDepsHash = "sha256-kBquKwMPQD/h50dFW4eST9shJq+xoOVX3uja2Mk8D5c=";
+    makeCacheWritable = true;
+
+    nativeBuildInputs = [
+      ffprefs
+      gitMinimal
+      jq
+      pkg-config
+      python3
+    ];
+    buildInputs = [ vips ];
+
+    postConfigure = ''
+      # The pinned Firefox source is supplied by Nix; builds cannot check the network.
+      substituteInPlace node_modules/@zen-browser/surfer/dist/index.js \
+        --replace-fail 'await (0, update_check_1.updateCheck)();' ""
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      jq -e \
+        '.version.version == "${firefoxVersion}" and .brands.release.release.displayVersion == "${version}"' \
+        surfer.json
+
+      mkdir engine
+      tar -xf ${firefoxSource} -C engine --strip-components=1
+      npm exec -- surfer ci --brand release --display-version ${version}
+      ffprefs .
+      python scripts/update_service_dumps.py
+      npm exec -- surfer import
+      python scripts/update_en_US_packs.py
+
+      # Surfer normally writes these during compilation, which buildMozillaMach handles.
+      for file in version.txt version_display.txt; do
+        echo ${version} > engine/browser/config/$file
+      done
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # Surfer links source files into the engine tree; make the result self-contained.
+      cp -rL engine "$out"
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+  };
+in
+(buildMozillaMach {
+  pname = "zen-browser";
+  version = firefoxVersion;
+  packageVersion = version;
+  applicationName = "Zen";
+  binaryName = "zen";
+  branding = "browser/branding/release";
+  src = preparedSource;
+
+  extraConfigureFlags = [
+    "--with-app-basename=Zen"
+    "--enable-update-channel=release"
+  ];
+
+  extraPreConfigure = ''
+    # Match upstream's compile-time telemetry setting as well as its preferences.
+    export MOZ_TELEMETRY_REPORTING=
+
+    # Zen uses the underlying Firefox version for extension compatibility and blocklists.
+    export ZEN_FIREFOX_VERSION=${firefoxVersion}
+  '';
+
+  tests = { inherit (nixosTests) zen-browser; };
+  updateScript = ./update.sh;
+
+  extraPassthru = {
+    inherit
+      ffprefs
+      firefoxSource
+      firefoxVersion
+      zenSource
+      ;
+  };
+
+  meta = {
+    description = "Firefox-based browser with vertical tabs and workspaces";
+    homepage = "https://zen-browser.app/";
+    changelog = "https://github.com/zen-browser/desktop/releases/tag/${version}";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers._0x4bs3nt ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "zen";
+  };
+}).override
+  {
+    enableAddonSigning = false;
+    enableAddonSideload = true;
+    enableCrashReporter = false;
+    enableDataReporting = false;
+  }
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/update.sh b/pkgs/by-name/ze/zen-browser-unwrapped/update.sh
new file mode 100755
index 000000000000..550eac207ece
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
+packageFile=pkgs/by-name/ze/zen-browser-unwrapped/package.nix
+attribute=zen-browser-unwrapped
+
+version=$(curl --fail --silent --show-error \
+  https://api.github.com/repos/zen-browser/desktop/releases/latest | jq -er .tag_name)
+currentVersion=$(nix eval --raw -f . "$attribute.version")
+
+if [[ "$version" == "$currentVersion" ]]; then
+  echo "Zen Browser is already at $version"
+  exit 0
+fi
+
+update-source-version "$attribute" "$version" \
+  --source-key=zenSource --file="$packageFile"
+
+sourcePath=$(nix-build --no-out-link -A "$attribute.zenSource")
+firefoxVersion=$(jq -er .version.version "$sourcePath/surfer.json")
+
+update-source-version "$attribute" "$firefoxVersion" \
+  --version-key=firefoxVersion --source-key=firefoxSource --file="$packageFile"
+
+nix-update --version=skip --no-src --override-filename "$packageFile" "$attribute.ffprefs"
+nix-update --version=skip --no-src --override-filename "$packageFile" "$attribute.src"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2863dfb8e605..5793b92adf05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9274,6 +9274,11 @@ with pkgs;
 
   zed-editor-fhs = zed-editor.fhs;
 
+  zen-browser = wrapFirefox zen-browser-unwrapped {
+    pname = "zen-browser";
+    hasMozSystemDirPatch = true;
+  };
+
   zynaddsubfx-fltk = zynaddsubfx.override {
     guiModule = "fltk";
   };
