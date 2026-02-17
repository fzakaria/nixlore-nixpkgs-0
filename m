From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roblox: init at 0.724.0.7240735
Date: Tue, 17 Feb 2026 15:09:40 +0000
Message-ID: <491420.patch.a42a8768d28f@nixpkgs.nixlore.dev>
In-Reply-To: <491420@nixpkgs.nixlore.dev>
References: <491420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491420/commits/a42a8768d28f48eae775389a7dbe54c2ceec4b61
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roblox/package.nix | 46 ++++++++++++++++++++++++++++++
 pkgs/by-name/ro/roblox/update.sh   | 28 ++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ro/roblox/package.nix
 create mode 100755 pkgs/by-name/ro/roblox/update.sh

diff --git a/pkgs/by-name/ro/roblox/package.nix b/pkgs/by-name/ro/roblox/package.nix
new file mode 100644
index 000000000000..befac8012287
--- /dev/null
+++ b/pkgs/by-name/ro/roblox/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  makeWrapper,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "roblox";
+  version = "0.724.0.7240735";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20260604191635/http://setup.rbxcdn.com/mac/arm64/version-b6bc8a3f6c184e6f-RobloxPlayer.zip";
+    hash = "sha256-l2p7zSjV8bZvetQyVVjRdy693hVk7SrBHxeGgIv1GdE=";
+    stripRoot = false;
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r $src/*.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Multiplayer game platform designed for playing games";
+    homepage = "https://www.roblox.com";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "RobloxPlayer.app";
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/ro/roblox/update.sh b/pkgs/by-name/ro/roblox/update.sh
new file mode 100755
index 000000000000..ae0fbc344966
--- /dev/null
+++ b/pkgs/by-name/ro/roblox/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq gnused gnugrep common-updater-scripts
+
+set -euo pipefail
+nix_file="$(dirname "$0")/package.nix"
+
+update_macos() {
+  cdn_versions_response="$(curl -fsSL "https://clientsettingscdn.roblox.com/v1/client-version/MacPlayer")"
+  upstream_version="$(echo "$cdn_versions_response" | jq -r '.version')"
+  client_upload_version="$(echo "$cdn_versions_response" | jq -r '.clientVersionUpload')"
+  url="setup.rbxcdn.com/mac/arm64/$client_upload_version-RobloxPlayer.zip";
+
+  current_nix_version=$(
+    grep 'version\s*=' "$nix_file" \
+    | sed -Ene 's/.*"(.*)".*/\1/p'
+  )
+
+  if [[ "$current_nix_version" != "$upstream_version" ]]; then
+    archive_url="https://web.archive.org/save"
+    archived_url=$(curl -s -I -L -o /dev/null "$archive_url/$url" -w '%{url_effective}')
+
+    update-source-version "pkgsCross.aarch64-darwin.roblox" "$upstream_version" "" "$archived_url" \
+      --file=$nix_file \
+      --ignore-same-version
+  fi
+}
+
+update_macos
