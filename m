From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fire-alpaca: init at 2.16.3
Date: Sun, 21 Jun 2026 04:35:28 +0000
Message-ID: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
In-Reply-To: <533820@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820/commits/887786d0406eaf42100e8c0243af326042497e23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire-alpaca/package.nix | 97 +++++++++++++++++++++++++
 pkgs/by-name/fi/fire-alpaca/update.sh   | 64 ++++++++++++++++
 2 files changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/fi/fire-alpaca/package.nix
 create mode 100755 pkgs/by-name/fi/fire-alpaca/update.sh

diff --git a/pkgs/by-name/fi/fire-alpaca/package.nix b/pkgs/by-name/fi/fire-alpaca/package.nix
new file mode 100644
index 000000000000..2cb7a62a4979
--- /dev/null
+++ b/pkgs/by-name/fi/fire-alpaca/package.nix
@@ -0,0 +1,97 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  makeBinaryWrapper,
+  stdenvNoCC,
+  unzip,
+}:
+
+let
+  pname = "fire-alpaca";
+  version = "2.16.3";
+  passthru.updateScript = ./update.sh;
+  meta = {
+    description = "Digital painting software";
+    longDescription = ''
+      FireAlpaca is a freeware paint tool that has been used
+      worldwide, supports 10 languages.
+    '';
+    homepage = "https://firealpaca.com";
+    license = lib.licenses.unfree;
+    mainProgram = "fire-alpaca";
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+in
+if stdenvNoCC.hostPlatform.system == "aarch64-darwin" then
+  stdenvNoCC.mkDerivation {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchurl {
+      # Extension lets the unzip setup hook recognize the archive
+      name = "FireAlpacaMac_${version}.zip";
+      url = "https://web.archive.org/web/20261016042941/https://firealpaca.com/download/mac";
+      hash = "sha256-CSLbKHZNsFimOgUy6QA7aS5fFt93KU62hOE2TKDBvjs=";
+    };
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+      unzip
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir --parents "$out"/Applications
+      cp --recursive FireAlpaca.app "$out"/Applications
+      makeWrapper "$out"/Applications/FireAlpaca.app/Contents/MacOS/FireAlpaca \
+        "$out"/bin/${meta.mainProgram}
+
+      runHook postInstall
+    '';
+  }
+else
+  appimageTools.wrapType2 rec {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+
+    src = fetchurl {
+      url = "https://web.archive.org/web/20260916202749/https://firealpaca.com/download/linux";
+      hash = "sha256-qjK4H2bfTDSAzdqo5clEfWgPBCW/L7A+JDWrSDCPsN8=";
+    };
+
+    extraInstallCommands =
+      let
+        appimageContents = appimageTools.extract {
+          inherit pname version src;
+        };
+      in
+      ''
+        install -Dm444 ${appimageContents}/FireAlpaca.desktop \
+          --target-directory="$out"/share/applications
+
+        substituteInPlace "$out"/share/applications/FireAlpaca.desktop \
+          --replace-fail Exec=FireAlpaca Exec=${meta.mainProgram}
+
+        cp --recursive ${appimageContents}/usr/share/icons $out/share
+      '';
+  }
diff --git a/pkgs/by-name/fi/fire-alpaca/update.sh b/pkgs/by-name/fi/fire-alpaca/update.sh
new file mode 100755
index 000000000000..8d6e8992730b
--- /dev/null
+++ b/pkgs/by-name/fi/fire-alpaca/update.sh
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl nix gnused
+set -euo pipefail
+
+nix_file=$(nix-instantiate --eval -A fire-alpaca.meta.position 2>/dev/null |
+  sed -re 's/^"(.*):[0-9]+"$/\1/')
+
+base_url=https://firealpaca.com/download
+archive_url=https://web.archive.org/save
+
+# Version is read from the filename that each download is served under, so
+# that it always describes the binaries that get pinned.
+download_version() {
+  curl -sfI "$base_url"/"$1" |
+    sed -nEe 's/^content-disposition:.*filename="?FireAlpaca[^0-9]*([0-9]+(\.[0-9]+)+).*/\1/Ip'
+}
+
+version=$(download_version linux)
+mac_version=$(download_version mac)
+if [[ -z "$version" || "$version" != "$mac_version" ]]; then
+  printf 'unexpected versions: linux %s, mac %s\n' "$version" "$mac_version" >&2
+  exit 1
+fi
+
+old_version=$(nix-instantiate --eval --raw -A fire-alpaca.version)
+if [[ "$version" == "$old_version" ]]; then
+  printf 'fire-alpaca is already at %s\n' "$version" >&2
+  exit 0
+fi
+
+# Each download is archived separately, because a snapshot timestamp that has
+# no capture of a URL redirects to the nearest, possibly outdated, capture.
+# Both downloads are verified before the file is edited, so that a failure
+# leaves no partial update behind.
+declare -A archived_urls sris
+for suffix in linux mac; do
+  live_url="$base_url"/"$suffix"
+
+  archived_url=$(
+    curl -sI -L -o /dev/null -w '%{url_effective}' --max-time 300 \
+      "$archive_url"/"$live_url" 2>/dev/null || true
+  )
+  if [[ "$archived_url" != https://web.archive.org/web/[0-9]*/"$live_url" ]]; then
+    printf 'web.archive.org/save failed for %s\n' "$live_url" >&2
+    exit 1
+  fi
+
+  hash=$(nix-prefetch-url "$archived_url")
+  live_hash=$(nix-prefetch-url "$live_url")
+  if [[ "$hash" != "$live_hash" ]]; then
+    printf '%s does not match %s\n' "$archived_url" "$live_url" >&2
+    exit 1
+  fi
+  archived_urls[$suffix]=$archived_url
+  sris[$suffix]=$(nix-hash --type sha256 --to-sri "$hash")
+done
+
+for suffix in linux mac; do
+  sed -i \
+    -e '\|url = ".*/download/'"$suffix"'";|{s|url = "[^"]*"|url = "'"${archived_urls[$suffix]}"'"|;n;s|hash = "[^"]*"|hash = "'"${sris[$suffix]}"'"|;}' \
+    "$nix_file"
+done
+
+sed -i "s/version = \"[0-9.]*\";/version = \"$version\";/" "$nix_file"
