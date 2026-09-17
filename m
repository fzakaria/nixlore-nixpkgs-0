From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wavterm: drop
Date: Thu, 17 Sep 2026 14:59:59 +0000
Message-ID: <564247.patch.0ae9b0e63668@nixpkgs.nixlore.dev>
In-Reply-To: <564247@nixpkgs.nixlore.dev>
References: <564247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564247/commits/0ae9b0e6366861f92fad842acb14096e55e8b504
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 153 ---------------------------
 pkgs/by-name/wa/waveterm/update.sh   |  33 ------
 pkgs/top-level/aliases.nix           |   1 +
 3 files changed, 1 insertion(+), 186 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waveterm/package.nix
 delete mode 100755 pkgs/by-name/wa/waveterm/update.sh

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
deleted file mode 100644
index b14d711a5127..000000000000
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ /dev/null
@@ -1,153 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  atk,
-  at-spi2-atk,
-  cups,
-  libdrm,
-  gtk3,
-  pango,
-  cairo,
-  libx11,
-  libxcomposite,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxrandr,
-  libgbm,
-  expat,
-  libxcb,
-  alsa-lib,
-  nss,
-  nspr,
-  vips,
-  udev,
-  libGL,
-  unzip,
-}:
-let
-  selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
-  pname = "waveterm";
-  version = "0.14.5";
-
-  passthru.updateScript = ./update.sh;
-
-  metaCommon = {
-    description = "Open-source, cross-platform terminal for seamless workflows";
-    homepage = "https://www.waveterm.dev";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.asl20;
-    platforms = [
-      "aarch64-linux"
-      "aarch64-darwin"
-      "x86_64-linux"
-    ];
-    maintainers = [ ];
-    knownVulnerabilities = [
-      "Uses Electron 41.1.0 which is EOL."
-      "CVE-2026-70606"
-    ];
-  };
-
-  linux = stdenv.mkDerivation {
-    inherit pname version passthru;
-
-    src =
-      let
-        arch = selectSystem {
-          x86_64-linux = "amd64";
-          aarch64-linux = "arm64";
-        };
-      in
-      fetchurl {
-        url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/waveterm-linux-${arch}-${version}.deb";
-        hash = selectSystem {
-          x86_64-linux = "sha256-aRrOVi5mog2XJ7i+6vmP5kpEXfZVI7sf0R7TD1b9E3s=";
-          aarch64-linux = "sha256-139jgwHkiQ3X/WTObXUyJwciiXg64PhAY/LRUeGGqlU=";
-        };
-      };
-
-    nativeBuildInputs = [
-      dpkg
-      autoPatchelfHook
-    ];
-
-    buildInputs = [
-      atk
-      at-spi2-atk
-      cups
-      libdrm
-      gtk3
-      pango
-      cairo
-      libx11
-      libxcomposite
-      libxdamage
-      libxext
-      libxfixes
-      libxrandr
-      libgbm
-      expat
-      libxcb
-      alsa-lib
-      nss
-      nspr
-      vips
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin $out/app
-      cp -r opt/Wave $out/app/waveterm
-      cp -r usr/share $out/share
-      substituteInPlace $out/share/applications/waveterm.desktop \
-        --replace-fail "/opt/Wave/" ""
-      ln -s $out/app/waveterm/waveterm $out/bin/waveterm
-
-      runHook postInstall
-    '';
-
-    preFixup = ''
-      patchelf --add-needed libGL.so.1 \
-        --add-rpath ${
-          lib.makeLibraryPath [
-            libGL
-            udev
-          ]
-        } $out/app/waveterm/waveterm
-    '';
-
-    meta = metaCommon // {
-      mainProgram = "waveterm";
-    };
-  };
-
-  darwin = stdenv.mkDerivation {
-    inherit pname version passthru;
-
-    src = fetchurl {
-      url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/Wave-darwin-arm64-${version}.zip";
-      hash = "sha256-84KU8LKKuEypdQhJCfxbII+w1qVhYBYmsQh9JGuxzA8=";
-    };
-
-    nativeBuildInputs = [ unzip ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/Applications
-      cp -r . "$out/Applications/Wave.app"
-
-      runHook postInstall
-    '';
-
-    meta = metaCommon // {
-      mainProgram = "Wave";
-    };
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/wa/waveterm/update.sh b/pkgs/by-name/wa/waveterm/update.sh
deleted file mode 100755
index 5d70fa08f18b..000000000000
--- a/pkgs/by-name/wa/waveterm/update.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
-
-set -eou pipefail
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/wavetermdev/waveterm/releases/latest | jq -r ".tag_name")
-latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; waveterm.version" | tr -d '"')
-
-echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-    echo "package is up-to-date"
-    exit 0
-fi
-
-for i in \
-    "x86_64-linux amd64" \
-    "aarch64-linux arm64"; do
-    set -- $i
-    prefetch=$(nix-prefetch-url "https://github.com/wavetermdev/waveterm/releases/download/v$latestVersion/waveterm-linux-$2-$latestVersion.deb")
-    hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $prefetch)
-    update-source-version waveterm $latestVersion $hash --system=$1 --ignore-same-version
-done
-
-for i in \
-    "aarch64-darwin arm64"; do
-    set -- $i
-    prefetch=$(nix-prefetch-url "https://github.com/wavetermdev/waveterm/releases/download/v$latestVersion/Wave-darwin-$2-$latestVersion.zip")
-    hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $prefetch)
-    update-source-version waveterm $latestVersion $hash --system=$1 --ignore-same-version
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f6a1f7348b8b..ee05c69451f4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2677,6 +2677,7 @@ mapAliases {
   wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
   wasynth = throw "'wasynth' has been removed as it was discontinued upstream."; # Added 2026-09-04
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
+  waveterm = throw "'waveterm' has been removed due to EOL Electron and lack of maintainers in nixpkgs"; # Added 2026-09-17
   wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   wayv = throw "'wayv' has been removed as it is broken and unmaintained upstream"; # Added 2026-05-05
   wayvr-dashboard = throw "'wayvr-dashboard' and 'wlx-overlay-s' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
