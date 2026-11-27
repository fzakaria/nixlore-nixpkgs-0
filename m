From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpPackages.phpmd: add update script
Date: Fri, 27 Nov 2026 15:01:07 +0000
Message-ID: <594214.patch.740657a6c3f5@nixpkgs.nixlore.dev>
In-Reply-To: <594214@nixpkgs.nixlore.dev>
References: <594214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594214/commits/740657a6c3f5a42b087b5a0b4309499005bc2f40
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phpmd/default.nix            |  2 +
 pkgs/development/php-packages/phpmd/update.sh | 45 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100755 pkgs/development/php-packages/phpmd/update.sh

diff --git a/pkgs/development/php-packages/phpmd/default.nix b/pkgs/development/php-packages/phpmd/default.nix
index 23d0a9a16504..6a2f41a1a0ed 100644
--- a/pkgs/development/php-packages/phpmd/default.nix
+++ b/pkgs/development/php-packages/phpmd/default.nix
@@ -24,6 +24,8 @@ php.buildComposerProject2 (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     changelog = "https://github.com/phpmd/phpmd/releases/tag/${finalAttrs.version}";
     description = "PHP code quality analyzer";
diff --git a/pkgs/development/php-packages/phpmd/update.sh b/pkgs/development/php-packages/phpmd/update.sh
new file mode 100755
index 000000000000..5d8670719ea0
--- /dev/null
+++ b/pkgs/development/php-packages/phpmd/update.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq php.packages.composer nix-update coreutils git
+
+set -eou pipefail
+
+PACKAGE_NAME="phpPackages.phpmd"
+PACKAGE_VERSION=$(nix eval --raw -f. $PACKAGE_NAME.version)
+PACKAGE_DIR="$(dirname "${BASH_SOURCE[0]}")"
+
+# Get latest version from git
+NEW_VERSION="$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/phpmd/phpmd/releases/latest" | jq '.tag_name' --raw-output)"
+
+# Fail if package and git version are the same
+if [[ "$PACKAGE_VERSION" == "$NEW_VERSION" ]]; then
+    echo "${PACKAGE_NAME} is up-to-date: ${PACKAGE_VERSION}"
+    exit 0
+fi
+
+# Generate composer.lock file
+TMPDIR=$(mktemp -d)
+trap 'rm -rf -- "${TMPDIR}"' EXIT
+
+git clone --depth 1 --branch "${NEW_VERSION}" https://github.com/phpmd/phpmd.git "${TMPDIR}/phpmd"
+# Resolve for the oldest PHP in nixpkgs
+OLDEST_PHP=$(nix eval --raw --impure --expr '
+  let
+    pkgs = import ./. { };
+    inherit (pkgs) lib;
+    interpreters = pkgs.callPackage ./pkgs/development/interpreters/php { };
+    versions = lib.mapAttrsToList (_: php: php.version) (
+      lib.filterAttrs (name: _: builtins.match "php[0-9]+" name != null) interpreters
+    );
+  in
+  lib.head (lib.sort lib.versionOlder versions)
+')
+cp "${TMPDIR}/phpmd/composer.json" "${TMPDIR}/composer.json.orig"
+composer -d "${TMPDIR}/phpmd" config platform.php "${OLDEST_PHP}"
+composer -d "${TMPDIR}/phpmd" update --no-scripts
+# Drop the override again and refresh only the content-hash, so the lock matches upstream composer.json
+cp "${TMPDIR}/composer.json.orig" "${TMPDIR}/phpmd/composer.json"
+composer -d "${TMPDIR}/phpmd" update --lock --no-install --no-scripts
+cp "${TMPDIR}/phpmd/composer.lock" "${PACKAGE_DIR}/composer.lock"
+
+# update default.nix version, hash and vendorHash
+nix-update $PACKAGE_NAME --version="${NEW_VERSION}"
