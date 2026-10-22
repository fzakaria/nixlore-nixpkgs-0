From: "Joshua Cold" <joshua.cold@securitymetrics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] riptide: update CEF in the update script
Date: Thu, 22 Oct 2026 17:33:15 +0000
Message-ID: <577470.patch.c513875b03ae@nixpkgs.nixlore.dev>
In-Reply-To: <577470@nixpkgs.nixlore.dev>
References: <577470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577470/commits/c513875b03aebe30fcaebd3746730c96003488d3
X-GitHub-Login: joshzcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ri/riptide/package.nix |  8 ++---
 pkgs/by-name/ri/riptide/update.sh   | 47 +++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/by-name/ri/riptide/update.sh

diff --git a/pkgs/by-name/ri/riptide/package.nix b/pkgs/by-name/ri/riptide/package.nix
index bd2d78cdd759..5d824421c673 100644
--- a/pkgs/by-name/ri/riptide/package.nix
+++ b/pkgs/by-name/ri/riptide/package.nix
@@ -13,12 +13,11 @@
   libGL,
   vulkan-loader,
   versionCheckHook,
-  nix-update-script,
 }:
 
 let
   # The CEF build for the pinned cef crate (154.5.0+154.0.34 is CEF 154.0.34).
-  # On a CEF upgrade, take these from https://cef-builds.spotifycdn.com/index.json.
+  # update.sh sets these from the release's Cargo.lock and https://cef-builds.spotifycdn.com/index.json.
   cefVersion = "154.0.34";
   cefGitRevision = "14c5a08";
   cefChromiumVersion = "154.0.8037.98";
@@ -137,9 +136,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  # nix-update bumps the version and hashes; a CEF upgrade in Cargo.lock also
-  # needs the cef* values above.
-  passthru.updateScript = nix-update-script { };
+  # Bumps the version and hashes, and the cef* values above when CEF changes.
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Keyboard-driven web browser with vim-like bindings, built on CEF";
diff --git a/pkgs/by-name/ri/riptide/update.sh b/pkgs/by-name/ri/riptide/update.sh
new file mode 100755
index 000000000000..90a746f147c1
--- /dev/null
+++ b/pkgs/by-name/ri/riptide/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gawk gnused jq nix nix-update
+
+set -euo pipefail
+
+ROOT="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
+
+nix-update riptide "$@"
+
+version=$(nix-instantiate --eval -E "with import ./. {}; riptide.version" | tr -d '"')
+
+# The cef crate's version is the crate's own, then the CEF build it binds: 154.5.0+154.0.34.
+lock=$(curl -fsSL "https://raw.githubusercontent.com/joshzcold/riptide/v$version/Cargo.lock")
+crate=$(awk '/^name = "cef"$/ { getline; gsub(/version = |"/, ""); print; exit }' <<<"$lock")
+cef_version=${crate#*+}
+current=$(sed -n 's/^  cefVersion = "\(.*\)";$/\1/p' "$ROOT/package.nix")
+
+echo "CEF for riptide $version: $cef_version (packaged: $current)"
+if [[ "$cef_version" == "$current" ]]; then
+  exit 0
+fi
+
+read -r cef_full chromium_version sha1 < <(curl -fsSL https://cef-builds.spotifycdn.com/index.json |
+  jq -r --arg build "$cef_version+" '[.linux64.versions[] | select(.cef_version | startswith($build))] | first
+    | "\(.cef_version) \(.chromium_version) \([.files[] | select(.type == "minimal") | .sha1] | first)"')
+git_revision=${cef_full#*+g}
+git_revision=${git_revision%%+*}
+
+url="https://cef-builds.spotifycdn.com/cef_binary_${cef_full}_linux64_minimal.tar.bz2"
+{
+  read -r hash
+  read -r path
+} < <(nix-prefetch-url --print-path "$url")
+if [[ "$(nix-hash --type sha1 --flat --base16 "$path")" != "$sha1" ]]; then
+  echo "$url doesn't match the index's SHA-1 $sha1" >&2
+  exit 1
+fi
+hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")
+
+sed -i -E \
+  -e "s/\([0-9.]+\+[0-9.]+ is CEF [0-9.]+\)/($crate is CEF $cef_version)/" \
+  -e "s/^(  cefVersion = \")[^\"]*/\1$cef_version/" \
+  -e "s/^(  cefGitRevision = \")[^\"]*/\1$git_revision/" \
+  -e "s/^(  cefChromiumVersion = \")[^\"]*/\1$chromium_version/" \
+  -e "s/^(  cefSha1 = \")[^\"]*/\1$sha1/" \
+  -e "s|^(      srcHashes.x86_64-linux = \")[^\"]*|\1$hash|" \
+  "$ROOT/package.nix"
