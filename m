From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/53] stellar-core: update cxxbridge-cmd in updateScript
Date: Sun, 06 Dec 2026 03:38:05 +0000
Message-ID: <598188.patch.3f841d5e9f3a@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/3f841d5e9f3a9a2730ac70b7a61d764c74e21189
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cxxbridge-cmd has to match the version of the cxx crate that stellar-core
locks, but the update script left it alone, so a release that bumps cxx
would end up with a mismatched cxxbridge.

Read the cxx version from the new source, and update cxxbridge-cmd if it
changed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/st/stellar-core/package.nix |  2 ++
 pkgs/by-name/st/stellar-core/update.sh   | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 0630a6f11a56..b0c046ebc486 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -232,6 +232,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    # needed for the update script
+    inherit cxxbridge-cmd;
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/st/stellar-core/update.sh b/pkgs/by-name/st/stellar-core/update.sh
index 4a242c8d4fb0..f3a0f1b7eef6 100755
--- a/pkgs/by-name/st/stellar-core/update.sh
+++ b/pkgs/by-name/st/stellar-core/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash common-updater-scripts coreutils curl jq nix perl
+#!nix-shell -i bash -p bash common-updater-scripts coreutils curl jq nix nix-update perl
 
 set -euo pipefail
 
@@ -64,6 +64,16 @@ mapfile -t soroban_protocols_to_update < <(jq -r '.[] | select(.needsUpdate).pro
 
 update-source-version "$attr" "$latest_version"
 
+# cxxbridge-cmd has to match the version of the cxx crate in stellar-core's
+# Cargo.lock.
+src="$(nix-build --no-out-link -A "$attr.src")"
+cxx_version="$(
+  awk '$0 == "name = \"cxx\"" { getline; gsub(/version = |"/, ""); print; exit }' "$src/Cargo.lock"
+)"
+if [[ "$cxx_version" != "$(nix-instantiate --eval --raw -A "$attr.cxxbridge-cmd.version")" ]]; then
+  nix-update "$attr.cxxbridge-cmd" --version "$cxx_version"
+fi
+
 SOROBAN_HASH_LINES="$soroban_hash_lines" \
 perl -0pi -e '
   s/(sorobanProtocolHashes = \{\n).*?(\n[[:space:]]+\};)/$1$ENV{SOROBAN_HASH_LINES}$2/s;
