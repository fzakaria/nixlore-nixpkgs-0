From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vicinae: add update script
Date: Wed, 12 Nov 2025 13:38:51 +0000
Message-ID: <460926.patch.a301cb6a0ece@nixpkgs.nixlore.dev>
In-Reply-To: <460926@nixpkgs.nixlore.dev>
References: <460926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460926/commits/a301cb6a0eceec228e4c6c6247a0ccc0dd46a404
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix |  2 ++
 pkgs/by-name/vi/vicinae/update.sh   | 31 +++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100755 pkgs/by-name/vi/vicinae/update.sh

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 9393aaa0fa4e..e0e3e9a4e155 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
     }"
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "A focused launcher for your desktop — native, fast, extensible";
     homepage = "https://github.com/vicinaehq/vicinae";
diff --git a/pkgs/by-name/vi/vicinae/update.sh b/pkgs/by-name/vi/vicinae/update.sh
new file mode 100755
index 000000000000..4a996c92a94d
--- /dev/null
+++ b/pkgs/by-name/vi/vicinae/update.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl common-updater-scripts jq prefetch-npm-deps
+# shellcheck shell=bash
+
+set -euo pipefail
+
+version=$(curl -s "https://api.github.com/repos/vicinaehq/vicinae/releases/latest" | jq -r ".tag_name" | tr -d v)
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+pushd "$(mktemp -d)"
+curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/typescript/api/package-lock.json" -o api-package-lock.json
+curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/typescript/extension-manager/package-lock.json" -o extension-manager-package-lock.json
+newApiDepsHash=$(prefetch-npm-deps api-package-lock.json)
+newExtensionManagerDepsHash=$(prefetch-npm-deps extension-manager-package-lock.json)
+popd
+
+PACKAGE_ROOT=$(dirname "${BASH_SOURCE[0]}")
+NIXPKGS_ROOT=$(realpath "$PACKAGE_ROOT"/../../../..)
+
+oldApiDepsHash=$(nix-instantiate --eval --strict --expr \
+  "(import \"$NIXPKGS_ROOT\" {}).vicinae.apiDeps.hash" | tr -d '"')
+oldExtensionManagerDepsHash=$(nix-instantiate --eval --strict --expr \
+  "(import \"$NIXPKGS_ROOT\" {}).vicinae.extensionManagerDeps.hash" | tr -d '"')
+
+update-source-version vicinae "$version"
+sed -i "s@$oldApiDepsHash@$newApiDepsHash@g" "$PACKAGE_ROOT"/package.nix
+sed -i "s@$oldExtensionManagerDepsHash@$newExtensionManagerDepsHash@g" "$PACKAGE_ROOT"/package.nix
