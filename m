From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prosody: add updateScript
Date: Fri, 27 Nov 2026 05:54:31 +0000
Message-ID: <593979.patch.17027347c4d8@nixpkgs.nixlore.dev>
In-Reply-To: <593979@nixpkgs.nixlore.dev>
References: <593979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593979/commits/17027347c4d8cbabce0e589a462f556fba1a5064
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro Jäckel <sandro.jaeckel@gmail.com>
Assisted-by: Claude Code (claude-opus-5-5)

fix update script
---
 pkgs/by-name/pr/prosody/package.nix |  1 +
 pkgs/by-name/pr/prosody/update.sh   | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100755 pkgs/by-name/pr/prosody/update.sh

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index bd2d580b7120..ad3681b5f571 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     communityModules = withCommunityModules;
     tests = { inherit (nixosTests) prosody prosody-mysql; };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/pr/prosody/update.sh b/pkgs/by-name/pr/prosody/update.sh
new file mode 100755
index 000000000000..fed0c84c3996
--- /dev/null
+++ b/pkgs/by-name/pr/prosody/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep mercurial common-updater-scripts
+
+set -euo pipefail
+
+oldVersion=$(nix-instantiate --eval -A prosody.version | tr -d '"')
+version=$(curl -sSfL https://prosody.im/downloads/source/ \
+  | grep -oP 'prosody-\K[0-9.]+(?=\.tar\.gz)' | sort -uV | tail -n1)
+
+if [[ "$version" == "$oldVersion" ]]; then
+  echo "prosody is up-to-date: $version"
+  exit 0
+fi
+
+update-source-version prosody "$version"
+
+oldRev=$(nix-instantiate --eval -A prosody.drvAttrs.communityModules.rev | tr -d '"')
+rev=$(hg identify -r default https://hg.prosody.im/prosody-modules)
+if [[ "$rev" != "$oldRev" ]]; then
+  update-source-version prosody --ignore-same-version \
+    --source-key=drvAttrs.communityModules --rev="$rev"
+fi
