From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: add update script
Date: Sun, 11 Oct 2026 22:20:41 +0000
Message-ID: <572990.patch.8b57eaa4e1d8@nixpkgs.nixlore.dev>
In-Reply-To: <572990@nixpkgs.nixlore.dev>
References: <572990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572990/commits/8b57eaa4e1d8af25d4aa7318d8b8253ed2d61c95
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/ti/ticktick/package.nix |  2 ++
 pkgs/by-name/ti/ticktick/update.sh   | 34 ++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100755 pkgs/by-name/ti/ticktick/update.sh

diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index 065855bcbfcf..68a28112a74d 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Powerful to-do & task management app with seamless cloud synchronization across all your devices";
     homepage = "https://ticktick.com/home/";
diff --git a/pkgs/by-name/ti/ticktick/update.sh b/pkgs/by-name/ti/ticktick/update.sh
new file mode 100755
index 000000000000..1bc18c7a0bfa
--- /dev/null
+++ b/pkgs/by-name/ti/ticktick/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p common-updater-scripts curl gnused nix
+
+set -euo pipefail
+
+download_url() {
+  curl -fsSI "https://ticktick.com/static/getApp/download?type=linux_deb_$1" |
+    sed -nE 's/^[Ll]ocation: (.*)\r$/\1/p'
+}
+
+source_hash() {
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+    "$(nix-prefetch-url "$1")"
+}
+
+x64_url=$(download_url x64)
+arm64_url=$(download_url arm64)
+
+version=${x64_url##*/}
+version=${version#ticktick-}
+version=${version%-amd64.deb}
+
+# Both architectures share one version in package.nix.
+if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ || "${arm64_url##*/}" != "ticktick-$version-arm64.deb" ]]; then
+  echo "Could not find matching Linux releases: $x64_url, $arm64_url" >&2
+  exit 1
+fi
+
+# Fetch both sources before editing, using immutable URLs from the redirects.
+x64_hash=$(source_hash "$x64_url")
+arm64_hash=$(source_hash "$arm64_url")
+
+update-source-version ticktick "$version" "$x64_hash" --system=x86_64-linux --ignore-same-version
+update-source-version ticktick "$version" "$arm64_hash" --system=aarch64-linux --ignore-same-version
