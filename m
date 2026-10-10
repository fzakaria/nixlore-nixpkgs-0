From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clightning: add update script
Date: Sat, 10 Oct 2026 09:49:01 +0000
Message-ID: <572434.patch.f9271e049654@nixpkgs.nixlore.dev>
In-Reply-To: <572434@nixpkgs.nixlore.dev>
References: <572434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572434/commits/f9271e049654f8f2b53c60e9a4e8f9b6b007ed85
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix        |   2 +
 pkgs/by-name/cl/clightning/update.sh          |   6 +
 .../cl/clightning/util/update-common.sh       | 108 ++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100755 pkgs/by-name/cl/clightning/update.sh
 create mode 100755 pkgs/by-name/cl/clightning/util/update-common.sh

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 08c462401e37..036e4160064e 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -103,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
   ) "-Wno-error=gnu-folding-constant";
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Bitcoin Lightning Network implementation in C";
     longDescription = ''
diff --git a/pkgs/by-name/cl/clightning/update.sh b/pkgs/by-name/cl/clightning/update.sh
new file mode 100755
index 000000000000..65e6219c1923
--- /dev/null
+++ b/pkgs/by-name/cl/clightning/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+
+getVersionFromTags=1 "$scriptDir"/util/update-common.sh clightning
diff --git a/pkgs/by-name/cl/clightning/util/update-common.sh b/pkgs/by-name/cl/clightning/util/update-common.sh
new file mode 100755
index 000000000000..da6ba1573642
--- /dev/null
+++ b/pkgs/by-name/cl/clightning/util/update-common.sh
@@ -0,0 +1,108 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl jq common-updater-scripts git gnupg
+set -euo pipefail
+
+trap 'echo "Error at ${BASH_SOURCE[0]}:$LINENO"' ERR
+
+pkgName=$1
+
+: "${getVersionFromTags:=}"
+: "${refetch:=}"
+
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$scriptDir"/../../../../..)
+
+evalNixpkgs() {
+  nix eval --impure --raw --expr "(with import \"$nixpkgs\" {}; $1)"
+}
+
+repo=$(evalNixpkgs "$pkgName.meta.homepage" | awk -F/ '{print $(NF-1)"/"$NF}')
+
+getLatestVersionTag() {
+  "$nixpkgs"/pkgs/common-updater/scripts/list-git-tags --url="https://github.com/${repo}" 2>/dev/null \
+    | grep -E '^v[0-9]' \
+    | sort -V | tail -1 | sed 's|^v||'
+}
+
+oldVersion=$(evalNixpkgs "$pkgName.version")
+if [[ $getVersionFromTags ]]; then
+  newVersion=$(getLatestVersionTag)
+else
+  newVersion=$(curl -s "https://api.github.com/repos/${repo}/releases" | jq -r '.[0].tag_name' | sed 's|^v||')
+fi
+
+if [[ $newVersion == "$oldVersion" && ! $refetch ]]; then
+  echo "nixpkgs already has the latest version $newVersion"
+  exit 0
+fi
+
+tmpdir=$(mktemp -d "/tmp/${pkgName}-verify.XXX")
+trap 'rm -rf "$tmpdir"' EXIT
+
+baseUrl="https://github.com/${repo}/releases/download/v${newVersion}"
+archiveName="${pkgName}-v${newVersion}.zip"
+sumName="SHA256SUMS-v${newVersion}"
+ascName="${sumName}.asc"
+
+echo "Downloading release files for v${newVersion}..."
+curl -sL -o "$tmpdir/$archiveName" "$baseUrl/$archiveName"
+curl -sL -o "$tmpdir/$sumName" "$baseUrl/$sumName"
+curl -sL -o "$tmpdir/$ascName" "$baseUrl/$ascName"
+
+export GNUPGHOME="$tmpdir/gnupg"
+mkdir -p "$GNUPGHOME" && \
+  chmod 700 "$GNUPGHOME"
+
+importKey() {
+  local fp=$1
+  echo "Fetching key: $fp"
+    gpg --batch --keyserver hkps://pgp.mit.edu --recv-keys "$fp"  || \
+      gpg --batch --keyserver hkps://keys.openpgp.org --recv-keys "$fp" || \
+        echo "Warning: Could not fetch key $fp from keyservers."
+}
+
+# Keys from: https://github.com/ElementsProject/lightning/blob/master/SECURITY.md
+fingerprints=(
+  # Alex Myers
+  "04374E42789BBBA9462E4767F3BF63F2747436AB"
+  # Peter Neuroth
+  "653B19F33DF7EFF3E9D1C94CC3F21EE387FF4CD2"
+  # Shahana Farooqui
+  "0CCA8183C13A2389A9C5FD29BFB015360049CB56"
+  # Madeline Paech
+  "7169D26272B50A3F531AA1C2A57AFC231B580804"
+  # Sangbida Chaudhuri
+  "1A371C2C30645FAA91AA6B7DB643E61284221961"
+  # Lagrang3
+  "C491580878207F03C3B966F9B4088CD4608A7CA1"
+  # daywalker90
+  "8A079421A871D0B1083511937AB4802ED5A639F3"
+  # Níckolas Goline
+  "A57656F8004F6FD68ED99C85BE277A87802A6F08"
+  # jaonoctus
+  "7B696A616F731337520B8A19D8F31505B581D617"
+  # Blockstream CLN Release
+  "616C52F99D0612B2A151B1074129A994AA7E9852"
+)
+
+for fp in "${fingerprints[@]}"; do
+  importKey "$fp"
+done
+
+echo
+echo "Verifying GPG signature of SHA256SUMS..."
+gpg --batch --verify "$tmpdir/$ascName" "$tmpdir/$sumName"
+
+echo
+echo "Verifying archive checksum against signed manifest..."
+(
+  cd "$tmpdir"
+  sha256sum --ignore-missing -c "$sumName"
+)
+
+newHash=$(nix --extra-experimental-features nix-command hash file "$tmpdir/$archiveName")
+
+echo
+echo "Updating $pkgName: $oldVersion -> $newVersion"
+(cd "$nixpkgs" && update-source-version "$pkgName" "$newVersion" "$newHash" --ignore-same-version)
+echo
