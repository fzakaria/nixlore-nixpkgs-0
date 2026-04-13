From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mas: add updateScript
Date: Mon, 13 Apr 2026 22:30:31 +0000
Message-ID: <509753.patch.cb0155c34e05@nixpkgs.nixlore.dev>
In-Reply-To: <509753@nixpkgs.nixlore.dev>
References: <509753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509753/commits/cb0155c34e05c17d11911463666ea4ecb8de3367
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix |  4 ++++
 pkgs/by-name/ma/mas/update.sh   | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100755 pkgs/by-name/ma/mas/update.sh

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 5e34f52f41bc..2b46f7eec175 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -9,6 +9,7 @@
   versionCheckHook,
   zsh,
 }:
+
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mas";
   version = "7.0.0";
@@ -60,6 +61,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Mac App Store command line interface";
     homepage = "https://github.com/mas-cli/mas";
@@ -67,6 +70,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "mas";
     maintainers = with lib.maintainers; [
       zachcoyle
+      tiferrei
     ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ma/mas/update.sh b/pkgs/by-name/ma/mas/update.sh
new file mode 100755
index 000000000000..6ed1b5b71a3c
--- /dev/null
+++ b/pkgs/by-name/ma/mas/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nurl gnused
+
+set -eu
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+
+VERSION="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/mas-cli/mas/releases/latest \
+  | jq -r '.tag_name | ltrimstr("v")')"
+
+URL="https://github.com/mas-cli/mas/releases/download/v${VERSION}/mas-${VERSION}-arm64.pkg"
+HASH=$(nurl --hash --expr \
+    "(import <nixpkgs> { }).fetchurl { url = \"$URL\"; }")
+
+sed -i "s/version = \".*\"/version = \"$VERSION\"/" "$NIX_DRV"
+sed -i "/arm64.pkg\";/{n; s|hash = \"sha256-.\{44\}\"|hash = \"$HASH\"|}" "$NIX_DRV"
