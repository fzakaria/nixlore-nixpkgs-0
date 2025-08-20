From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo-party: drop
Date: Wed, 20 Aug 2025 06:29:54 +0000
Message-ID: <435188.patch.2b4121844195@nixpkgs.nixlore.dev>
In-Reply-To: <435188@nixpkgs.nixlore.dev>
References: <435188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435188/commits/2b4121844195bfd721093e94a084c5113d80e9e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software has long violated the upstream license https://github.com/MetaCubeX/mihomo/tree/Alpha#license. Moreover, its former main developer sold it, and malicious code may have been added to the software afterward.
---
 pkgs/by-name/mi/mihomo-party/package.nix | 91 ------------------------
 pkgs/by-name/mi/mihomo-party/update.sh   | 23 ------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 pkgs/by-name/mi/mihomo-party/package.nix
 delete mode 100755 pkgs/by-name/mi/mihomo-party/update.sh

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
deleted file mode 100644
index b5a8cbf3ad9a..000000000000
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  nss,
-  nspr,
-  alsa-lib,
-  openssl,
-  webkitgtk_4_1,
-  udev,
-  libayatana-appindicator,
-  libGL,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mihomo-party";
-  version = "1.8.4";
-
-  src =
-    let
-      selectSystem =
-        attrs:
-        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-      arch = selectSystem {
-        x86_64-linux = "amd64";
-        aarch64-linux = "arm64";
-      };
-    in
-    fetchurl {
-      url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${finalAttrs.version}/mihomo-party-linux-${finalAttrs.version}-${arch}.deb";
-      hash = selectSystem {
-        x86_64-linux = "sha256-bbKW4kz1v+yF0ZsH9Ew+c780LCdyJUi8tIiHV09An8s=";
-        aarch64-linux = "sha256-72NAoFCt+Uwbt1blwHNM7FePUX0D6AZoqW3XF0NkT28=";
-      };
-    };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    nss
-    nspr
-    alsa-lib
-    openssl
-    webkitgtk_4_1
-    (lib.getLib stdenv.cc.cc)
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r opt $out/opt
-    cp -r usr/share $out/share
-    substituteInPlace $out/share/applications/mihomo-party.desktop \
-      --replace-fail "/opt/mihomo-party/mihomo-party" "mihomo-party"
-    ln -s $out/opt/mihomo-party/mihomo-party $out/bin/mihomo-party
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    patchelf --add-needed libGL.so.1 \
-      --add-rpath ${
-        lib.makeLibraryPath [
-          libGL
-          udev
-          libayatana-appindicator
-        ]
-      } $out/opt/mihomo-party/mihomo-party
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Another Mihomo GUI";
-    homepage = "https://github.com/mihomo-party-org/mihomo-party";
-    mainProgram = "mihomo-party";
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    license = lib.licenses.gpl3Plus;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ ];
-  };
-})
diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
deleted file mode 100755
index 9e12398c0068..000000000000
--- a/pkgs/by-name/mi/mihomo-party/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
-latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; mihomo-party.version" | tr -d '"')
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
-    prefetch=$(nix-prefetch-url "https://github.com/mihomo-party-org/mihomo-party/releases/download/v$latestVersion/mihomo-party-linux-$latestVersion-$2.deb")
-    hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $prefetch)
-    update-source-version mihomo-party $latestVersion $hash --system=$1 --ignore-same-version
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eb9c5f9ddad4..2638723f92f9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1316,6 +1316,7 @@ mapAliases {
   midori = throw "'midori' original project has been abandonned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19
   midori-unwrapped = midori; # Added 2025-05-19
   MIDIVisualizer = midivisualizer; # Added 2024-06-12
+  mihomo-party = throw "'mihomo-party' has been removed due to upstream license violation"; # Added 2025-08-20
   mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
   mime-types = mailcap; # Added 2022-01-21
   minetest = luanti; # Added 2024-11-11
