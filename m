From: "gruvw" <gruvw.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mornye: add update script
Date: Tue, 17 Nov 2026 21:56:46 +0000
Message-ID: <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
In-Reply-To: <589649@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649/commits/a684132f58f4b8d20f92b5382461af3a0181889a
X-GitHub-Login: gruvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mornye/package.nix |  2 ++
 pkgs/by-name/mo/mornye/update.sh   | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/by-name/mo/mornye/update.sh

diff --git a/pkgs/by-name/mo/mornye/package.nix b/pkgs/by-name/mo/mornye/package.nix
index fc282896196c..d1ec369018a2 100644
--- a/pkgs/by-name/mo/mornye/package.nix
+++ b/pkgs/by-name/mo/mornye/package.nix
@@ -58,6 +58,8 @@ appimageTools.wrapType2 (finalAttrs: {
     fi
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Desktop music player and library manager";
     homepage = "https://desktop.mornye.com";
diff --git a/pkgs/by-name/mo/mornye/update.sh b/pkgs/by-name/mo/mornye/update.sh
new file mode 100755
index 000000000000..1833adbfe7c5
--- /dev/null
+++ b/pkgs/by-name/mo/mornye/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+latest=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+  https://api.github.com/repos/mornyeapp/Mornye-Desktop/releases/latest \
+  | jq -r .tag_name | sed 's/^v//')
+current=$(nix-instantiate --eval -A mornye.version | tr -d '"')
+
+if [[ "$latest" == "$current" ]]; then
+  echo "mornye is up to date ($current)"
+  exit 0
+fi
+
+for system in x86_64-linux aarch64-linux; do
+  arch=${system%-linux}
+  url="https://github.com/mornyeapp/Mornye-Desktop/releases/download/v$latest/Mornye-v$latest-linux-$arch.AppImage"
+  hash=$(nix --extra-experimental-features nix-command \
+    store prefetch-file --json --hash-type sha256 "$url" | jq -r .hash)
+  update-source-version mornye "$latest" "$hash" \
+    --system="$system" --ignore-same-version
+done
