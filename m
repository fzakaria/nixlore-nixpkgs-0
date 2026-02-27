From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junie: init at 888.26
Date: Fri, 27 Feb 2026 13:21:27 +0000
Message-ID: <494818.patch.1794331dcc01@nixpkgs.nixlore.dev>
In-Reply-To: <494818@nixpkgs.nixlore.dev>
References: <494818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494818/commits/1794331dcc01d7e33768d58e9884e0398521bed5
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junie/package.nix | 111 ++++++++++++++++++++++++++++++
 pkgs/by-name/ju/junie/source.json |  14 ++++
 pkgs/by-name/ju/junie/update.sh   |  30 ++++++++
 3 files changed, 155 insertions(+)
 create mode 100644 pkgs/by-name/ju/junie/package.nix
 create mode 100644 pkgs/by-name/ju/junie/source.json
 create mode 100755 pkgs/by-name/ju/junie/update.sh

diff --git a/pkgs/by-name/ju/junie/package.nix b/pkgs/by-name/ju/junie/package.nix
new file mode 100644
index 000000000000..5a33ce5e1fa0
--- /dev/null
+++ b/pkgs/by-name/ju/junie/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  fetchurl,
+  unzip,
+  makeWrapper,
+  autoPatchelfHook,
+  stdenv,
+  zlib,
+  pcsclite,
+  libx11,
+  libxrender,
+  libxtst,
+  libxi,
+  harfbuzz,
+  freetype,
+  libjpeg8,
+  lcms2,
+  giflib,
+  alsa-lib,
+  versionCheckHook,
+}:
+
+let
+  source = lib.importJSON ./source.json;
+  platform = stdenv.hostPlatform.system;
+  throwSystem = throw "Unsupported system: ${platform}";
+  platformInfo = source.platforms.${platform} or throwSystem;
+in
+stdenv.mkDerivation {
+  pname = "junie";
+  inherit (source) version;
+
+  src = fetchurl {
+    url = "https://github.com/JetBrains/junie/releases/download/${source.version}/junie-release-${source.version}-${
+      {
+        aarch64-linux = "linux-aarch64";
+        x86_64-linux = "linux-amd64";
+        aarch64-darwin = "macos-aarch64";
+      }
+      .${platform} or throwSystem
+    }.zip";
+    inherit (platformInfo) hash;
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc
+    zlib
+    pcsclite
+    libx11
+    libxrender
+    libxtst
+    libxi
+    harfbuzz
+    freetype
+    libjpeg8
+    lcms2
+    giflib
+    alsa-lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/libexec
+    cp -r junie-app $out/libexec/junie-app
+
+    makeWrapper $out/libexec/junie-app/bin/junie $out/bin/junie
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r Applications/junie.app $out/Applications/junie.app
+
+    makeWrapper $out/Applications/junie.app/Contents/MacOS/junie $out/bin/junie
+  ''
+  + ''
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "JUNIE_HOME" ];
+  preVersionCheck = ''
+    export JUNIE_HOME="$(mktemp -d)/.junie"
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    mainProgram = "junie";
+    description = "AI coding assistant CLI by JetBrains";
+    homepage = "https://www.jetbrains.com/junie/";
+    downloadPage = "https://github.com/JetBrains/junie/releases";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames source.platforms;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+}
diff --git a/pkgs/by-name/ju/junie/source.json b/pkgs/by-name/ju/junie/source.json
new file mode 100644
index 000000000000..06ab2bd917b3
--- /dev/null
+++ b/pkgs/by-name/ju/junie/source.json
@@ -0,0 +1,14 @@
+{
+  "version": "888.26",
+  "platforms": {
+    "aarch64-linux": {
+      "hash": "sha256-5F0qMDqW7938y5O/yo/ZIA1SGzJaHp332rIyreAHPcs="
+    },
+    "x86_64-linux": {
+      "hash": "sha256-KuMfBupHrW5cEzM9aKzM3qN2K5qKk8jkGz77bkNFk98="
+    },
+    "aarch64-darwin": {
+      "hash": "sha256-Z0rd3Jbp8/cLE22/tiq3jM4LWIpHh+H7ezUQdSW30f4="
+    }
+  }
+}
\ No newline at end of file
diff --git a/pkgs/by-name/ju/junie/update.sh b/pkgs/by-name/ju/junie/update.sh
new file mode 100755
index 000000000000..9e0a0b5e09d8
--- /dev/null
+++ b/pkgs/by-name/ju/junie/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+#shellcheck shell=bash
+
+set -euo pipefail
+
+update_info_url="https://raw.githubusercontent.com/jetbrains-junie/junie/main/update-info.jsonl"
+source_file="pkgs/by-name/ju/junie/source.json"
+
+update_info=$(curl -fsSL "$update_info_url")
+
+version=$(jq -sr 'max_by(.version | split(".") | map(tonumber)).version' <<<"$update_info")
+
+linux_aarch64_hash=$(jq -sr --arg v "$version" 'map(select(.version == $v and .platform == "linux-aarch64"))[-1].sha256' <<<"$update_info")
+linux_x86_64_hash=$(jq -sr --arg v "$version" 'map(select(.version == $v and .platform == "linux-amd64"))[-1].sha256' <<<"$update_info")
+darwin_aarch64_hash=$(jq -sr --arg v "$version" 'map(select(.version == $v and .platform == "macos-aarch64"))[-1].sha256' <<<"$update_info")
+
+jq -n \
+  --arg version "$version" \
+  --arg linuxAarch64Hash "$(nix-hash --type sha256 --to-sri "$linux_aarch64_hash")" \
+  --arg linuxX86_64Hash "$(nix-hash --type sha256 --to-sri "$linux_x86_64_hash")" \
+  --arg darwinAarch64Hash "$(nix-hash --type sha256 --to-sri "$darwin_aarch64_hash")" \
+  '{
+    version: $version,
+    platforms: {
+      "aarch64-linux": { hash: $linuxAarch64Hash },
+      "x86_64-linux": { hash: $linuxX86_64Hash },
+      "aarch64-darwin": { hash: $darwinAarch64Hash }
+    }
+  }' >"$source_file"
