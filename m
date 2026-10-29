From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stretchly: 1.19.0 -> 1.22.1
Date: Thu, 29 Oct 2026 11:26:20 +0000
Message-ID: <580474.patch.4727f3845913@nixpkgs.nixlore.dev>
In-Reply-To: <580474@nixpkgs.nixlore.dev>
References: <580474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580474/commits/4727f38459130acac227fd6ccd758299d59786de
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hovancik/stretchly/blob/v1.22.1/CHANGELOG.md

Since 1.21.0 the app ships the native node-desktop-idle-v2 module and
imports it unconditionally at startup, so the x86_64 tarball no longer
works on aarch64-linux; use the per-system release tarballs, restrict
platforms to those two and set sourceProvenance. The .node files need
libstdc++, so patch them with autoPatchelfHook.

Since 1.20.0 the autostart entry is created from the openAtLogin config
value on startup. auto-launch defaults to process.execPath, which is the
bare electron binary, so point it at the wrapper instead, and rewrite
the entry on every start so it follows the current store path.

Replace nix-update-script with a script that updates both hashes.
---
 pkgs/by-name/st/stretchly/package.nix | 62 ++++++++++++++++++++++-----
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stretchly/package.nix b/pkgs/by-name/st/stretchly/package.nix
index f30de9d30191..66d074ca8824 100644
--- a/pkgs/by-name/st/stretchly/package.nix
+++ b/pkgs/by-name/st/stretchly/package.nix
@@ -2,33 +2,61 @@
   stdenv,
   lib,
   fetchurl,
+  asar,
   makeWrapper,
+  autoPatchelfHook,
   electron,
   makeDesktopItem,
-  nix-update-script,
+  writeScript,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stretchly";
-  version = "1.19.0";
+  version = "1.22.1";
 
-  src = fetchurl {
-    url = "https://github.com/hovancik/stretchly/releases/download/v${finalAttrs.version}/stretchly-${finalAttrs.version}.tar.xz";
-    hash = "sha256-llcKbzlqGMxwrqH1qvQo4fHxO0C1itVZ5wlkwL1IOOU=";
-  };
+  src =
+    let
+      selectSystem =
+        attrs:
+        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+      suffix = selectSystem {
+        x86_64-linux = "";
+        aarch64-linux = "-arm64";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/hovancik/stretchly/releases/download/v${finalAttrs.version}/stretchly-${finalAttrs.version}${suffix}.tar.xz";
+      hash = selectSystem {
+        x86_64-linux = "sha256-Q5Z6os50E5D5aqBK/k5GBlgo3i1HmpOl3atrhvvPGnI=";
+        aarch64-linux = "sha256-B3jqQbrjPwZlfIH2Jd8H0tRMT0TDYlfNL6n+ETBDsmg=";
+      };
+    };
 
   icon = fetchurl {
     url = "https://raw.githubusercontent.com/hovancik/stretchly/v${finalAttrs.version}/stretchly_128x128.png";
     hash = "sha256-tO0cNKopG/recQus7KDUTyGpApvR5/tpmF5C4V14DnI=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    asar
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin $out/share/stretchly/
-    mv resources/app.asar* $out/share/stretchly/
+    asar extract resources/app.asar app
+    substituteInPlace app/app/utils/autostartManager.js \
+      --replace-fail "new AutoLaunch({ name: 'stretchly' })" \
+        "new AutoLaunch({ name: 'stretchly', path: '$out/bin/stretchly' })"
+    substituteInPlace app/app/main.js \
+      --replace-fail "if (openAtLogin !== currentAutostartValue)" \
+        "if (openAtLogin || openAtLogin !== currentAutostartValue)"
+    asar pack --unpack '*.node' app $out/share/stretchly/app.asar
 
     mkdir -p $out/share/applications
     ln -s ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
@@ -49,7 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = writeScript "update-stretchly" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p nix curl jq common-updater-scripts
+      set -euo pipefail
+      latestVersion=$(curl -sL https://api.github.com/repos/hovancik/stretchly/releases/latest | jq -r .tag_name | sed 's/^v//')
+      for system in x86_64-linux aarch64-linux; do
+        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "https://github.com/hovancik/stretchly/releases/download/v$latestVersion/stretchly-$latestVersion$([[ $system == aarch64-linux ]] && echo -arm64).tar.xz"))
+        update-source-version stretchly "$latestVersion" "$hash" --system="$system" --ignore-same-version --ignore-same-hash
+      done
+      update-source-version stretchly "$latestVersion" --source-key=icon --ignore-same-version --ignore-same-hash
+    '';
   };
 
   meta = {
@@ -63,9 +101,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://hovancik.net/stretchly";
     downloadPage = "https://hovancik.net/stretchly/downloads/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ _1000101 ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "stretchly";
   };
 })
