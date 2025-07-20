From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cider-2: add update script
Date: Sun, 20 Jul 2025 20:11:17 +0000
Message-ID: <427005.patch.8efc2f9af7ce@nixpkgs.nixlore.dev>
In-Reply-To: <427005@nixpkgs.nixlore.dev>
References: <427005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427005/commits/8efc2f9af7ce480760d2c908dc2fbb792d35f155
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix |  2 ++
 pkgs/by-name/ci/cider-2/updater.sh  | 35 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100755 pkgs/by-name/ci/cider-2/updater.sh

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index f800829c9f83..95b956ba0f2d 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation rec {
       $out/share/icons/hicolor/256x256/apps/cider.png
   '';
 
+  passthru.updateScript = ./updater.sh;
+
   meta = {
     description = "Powerful music player that allows you listen to your favorite tracks with style";
     homepage = "https://cider.sh";
diff --git a/pkgs/by-name/ci/cider-2/updater.sh b/pkgs/by-name/ci/cider-2/updater.sh
new file mode 100755
index 000000000000..20ab34f37465
--- /dev/null
+++ b/pkgs/by-name/ci/cider-2/updater.sh
@@ -0,0 +1,35 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nix-prefetch jq
+# shellcheck shell=bash
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+LATEST_DEB=$(curl -s https://repo.cider.sh/apt/pool/main/ | \
+    grep -oP 'cider-v(\d+\.\d+\.\d+)-linux-x64\.deb' | \
+    sort -rV | head -n 1)
+
+if [[ -z "$LATEST_DEB" ]]; then
+  echo "Could not find latest Cider .deb!" >&2
+  exit 1
+fi
+
+NEW_VERSION=$(echo "$LATEST_DEB" | sed -E 's|cider-v([0-9.]+)-linux-x64\.deb|\1|')
+DEB_URL="https://repo.cider.sh/apt/pool/main/${LATEST_DEB}"
+
+OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
+
+echo "comparing versions $OLD_VERSION -> $NEW_VERSION"
+if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
+    echo "Already up to date!"
+    if [[ "${1-default}" != "--deps-only" ]]; then
+      exit 0
+    fi
+fi
+
+cd ../../../..
+
+if [[ "${1-default}" != "--deps-only" ]]; then
+    SHA="$(nix-prefetch-url --quiet --unpack --type sha256 $DEB_URL)"
+    SRI=$(nix --experimental-features nix-command hash to-sri "sha256:$SHA")
+    update-source-version cider-2 "$NEW_VERSION" "$SRI"
+fi
