From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratspeak: init at 1.0.25
Date: Thu, 30 Jul 2026 19:06:11 +0000
Message-ID: <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
In-Reply-To: <547494@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494/commits/7490ec4ea4e297c5b739117e57914907533d7946
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/ra/ratspeak/package.nix | 118 +++++++++++++++++++++++++++
 pkgs/by-name/ra/ratspeak/update.sh   |  72 ++++++++++++++++
 2 files changed, 190 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratspeak/package.nix
 create mode 100755 pkgs/by-name/ra/ratspeak/update.sh

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
new file mode 100644
index 000000000000..c005a239ab9a
--- /dev/null
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-tauri,
+  alsa-lib,
+  dbus,
+  glib-networking,
+  libayatana-appindicator,
+  libsoup_3,
+  openssl,
+  pcsclite,
+  perl,
+  pkg-config,
+  udev,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
+
+let
+  # Ratspeak resolves its protocol crates by relative path from sibling
+  # checkouts (../rsReticulum and friends). Upstream does not tag the
+  # siblings together with every app release, so each one is pinned to the
+  # revision current at the v1.0.25 release date.
+  rsReticulum = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "rsReticulum";
+    rev = "17e6107aa8fb9a5b0c2cac2f4fe4b68655593bd8";
+    hash = "sha256-0HjeGZ57eiz9z9akc+ESdZLAN+/uR9LyNaMLgYiTPO8=";
+  };
+  rsLXMF = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "rsLXMF";
+    rev = "393478019b3a076abc7af5f0d2c7b980b3329550";
+    hash = "sha256-uCoU4HtdRy6sB8vi5BtifKFAy0a7FPuHuuRb1EJTJ2c=";
+  };
+  rsLXST = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "rsLXST";
+    rev = "e3f80815bcf1c1d6af1c07135dfe05b6163d596a";
+    hash = "sha256-921xMNdneOTurUoUR5ImPEB8ztfEQLl9jCZY+s9Cjuo=";
+  };
+  lrgp-rs = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "lrgp-rs";
+    rev = "0b55361ebf91c1caa09d5ed8ab88ac0a6d955de6";
+    hash = "sha256-MZGWGCWLc+suHCD9NFV6m8A4EP4pLfogaqm93pMk/ss=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ratspeak";
+  version = "1.0.25";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "Ratspeak";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HJH31dAnmSK85AkX+ufvmo+Nmd9X6xmLO06Lys8kces=";
+  };
+
+  # The app expects the protocol repos next to its own checkout.
+  postUnpack = ''
+    cp -r ${rsReticulum} rsReticulum
+    cp -r ${rsLXMF} rsLXMF
+    cp -r ${rsLXST} rsLXST
+    cp -r ${lrgp-rs} lrgp-rs
+    chmod -R u+w rsReticulum rsLXMF rsLXST lrgp-rs
+  '';
+
+  cargoHash = "sha256-XumEJazJux0FFLS6qcruaXdOLsZ9hfn8Q/hA9Ot4RzM=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    perl
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    dbus
+    glib-networking
+    libayatana-appindicator
+    libsoup_3
+    openssl
+    pcsclite
+    udev
+    webkitgtk_4_1
+  ];
+
+  # The dashboard ships modular CSS; the app serves the concatenated file.
+  preBuild = ''
+    bash dashboard/build-css.sh
+  '';
+
+  # The tray icon library is dlopened at runtime, not linked.
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+    )
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
+    homepage = "https://github.com/ratspeak/Ratspeak";
+    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ eldios ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ratspeak";
+  };
+})
diff --git a/pkgs/by-name/ra/ratspeak/update.sh b/pkgs/by-name/ra/ratspeak/update.sh
new file mode 100755
index 000000000000..66dec65a58d4
--- /dev/null
+++ b/pkgs/by-name/ra/ratspeak/update.sh
@@ -0,0 +1,72 @@
+#!/usr/bin/env bash
+# Update ratspeak to the latest upstream release tag.
+#
+# Ratspeak resolves its protocol crates from sibling checkouts, so a version
+# bump means updating five pins together: the app tag plus the four sibling
+# revisions current at that tag's date. Requires: curl, jq, nix, sed.
+set -euo pipefail
+cd "$(dirname "$0")"
+
+github_api() {
+    curl -sfL -H "Accept: application/vnd.github+json" \
+        ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+        "https://api.github.com/$1"
+}
+
+# Works both from the standalone packaging flake and from a nixpkgs checkout.
+build() {
+    if [ -f flake.nix ]; then
+        nix build .#ratspeak
+    else
+        nix-build "$(git rev-parse --show-toplevel)" -A ratspeak --no-out-link
+    fi
+}
+
+prefetch() {
+    nix flake prefetch --json "github:ratspeak/$1/$2" | jq -r .hash
+}
+
+current=$(sed -nE 's/^ *version = "([^"]+)";$/\1/p' package.nix | head -1)
+# releases/latest skips pre-releases (rc tags) on purpose.
+tag=${RATSPEAK_TAG:-$(github_api repos/ratspeak/Ratspeak/releases/latest | jq -r .tag_name)}
+new=${tag#v}
+
+if [ "$new" = "$current" ] && [ -z "${RATSPEAK_TAG:-}" ]; then
+    echo "ratspeak is up to date ($current)"
+    exit 0
+fi
+
+tag_date=$(github_api "repos/ratspeak/Ratspeak/commits/$tag" | jq -r .commit.committer.date)
+echo "updating ratspeak $current -> $new (tagged $tag_date)"
+
+sed -i -E "s|^( *version = )\"[^\"]+\";|\1\"$new\";|" package.nix
+
+app_hash=$(prefetch Ratspeak "$tag")
+sed -i "/repo = \"Ratspeak\";/,/hash = / s|hash = \".*\";|hash = \"$app_hash\";|" package.nix
+
+for repo in rsReticulum rsLXMF rsLXST lrgp-rs; do
+    rev=$(github_api "repos/ratspeak/$repo/commits?until=$tag_date&per_page=1" | jq -r '.[0].sha')
+    hash=$(prefetch "$repo" "$rev")
+    echo "  $repo -> $rev"
+    sed -i \
+        -e "/repo = \"$repo\";/,/hash = / s|rev = \".*\";|rev = \"$rev\";|" \
+        -e "/repo = \"$repo\";/,/hash = / s|hash = \".*\";|hash = \"$hash\";|" \
+        package.nix
+done
+
+# Two-pass cargoHash: reset to the fake hash, read the real one from the
+# vendor mismatch error, write it back. The build failure is expected here,
+# so it must not trip set -e/pipefail.
+fake="sha256-$(printf 'A%.0s' {1..43})="
+sed -i -E "s|^( *cargoHash = )\".*\";|\1\"$fake\";|" package.nix
+build_log=$(build 2>&1 || true)
+cargo_hash=$(printf '%s\n' "$build_log" | sed -nE 's/^ *got: *(sha256-.*)$/\1/p' | head -1)
+if [ -z "$cargo_hash" ]; then
+    echo "error: could not extract cargoHash from build output" >&2
+    exit 1
+fi
+sed -i -E "s|^( *cargoHash = )\".*\";|\1\"$cargo_hash\";|" package.nix
+
+echo "verifying build..."
+build
+echo "ratspeak updated to $new"
