From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] losslesscut: create a custom `updateScript`
Date: Tue, 14 Jul 2026 12:33:01 +0000
Message-ID: <541784.patch.b4d510f2f5ee@nixpkgs.nixlore.dev>
In-Reply-To: <541784@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784/commits/b4d510f2f5ee0c1da180e86ced452ab030e9af2a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `nix-update` doesn't handle `yarn-berry-fetcher
missing-hashes` by itself.
---
 pkgs/by-name/lo/losslesscut/package.nix |  4 ++--
 pkgs/by-name/lo/losslesscut/update.sh   | 20 ++++++++++++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/lo/losslesscut/update.sh

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index de14db04ca23..bb647b74c628 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -11,7 +11,6 @@
   copyDesktopItems,
   makeDesktopItem,
   imagemagick,
-  nix-update-script,
 }:
 let
   yarn-berry = yarn-berry_4;
@@ -183,11 +182,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Swiss army knife of lossless video/audio editing";
     homepage = "https://losslesscut.app/";
+    changelog = "https://github.com/mifi/lossless-cut/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       shelvacu
diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
new file mode 100755
index 000000000000..612820739d94
--- /dev/null
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix curl coreutils jq nix-update yarn-berry.yarn-berry-fetcher
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion"
+
+src=$(nix-build --no-link "$PWD" -A "$UPDATE_NIX_PNAME.src")
+yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$ROOT/missing-hashes.json"
+
+nix-update "$UPDATE_NIX_PNAME" --version skip
