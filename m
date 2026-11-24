From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpPackages.php-cs-fixer: resolve composer.lock for the oldest supported PHP in update script
Date: Tue, 24 Nov 2026 20:23:06 +0000
Message-ID: <592696.patch.1ac666bb5bf4@nixpkgs.nixlore.dev>
In-Reply-To: <592696@nixpkgs.nixlore.dev>
References: <592696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592696/commits/1ac666bb5bf4588cd0ddaa184c527b6a1727aefa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b84061d8e1c96ed62d435c06ea5f90c55fff1daf)
---
 .../php-packages/php-cs-fixer/update.sh       | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/php-cs-fixer/update.sh b/pkgs/development/php-packages/php-cs-fixer/update.sh
index 61fec381e298..9496969b20b7 100755
--- a/pkgs/development/php-packages/php-cs-fixer/update.sh
+++ b/pkgs/development/php-packages/php-cs-fixer/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq php85.packages.composer nix-update coreutils
+#!nix-shell -i bash -p curl jq php.packages.composer nix-update coreutils
 
 set -eou pipefail
 
@@ -23,7 +23,24 @@ trap 'rm -rf -- "${TMPDIR}"' EXIT
 
 git clone --depth 1 --branch "${GIT_VERSION}" https://github.com/PHP-CS-Fixer/PHP-CS-Fixer.git "${TMPDIR}/php-cs-fixer"
 rm -f "${TMPDIR}/php-cs-fixer/composer.lock"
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
+cp "${TMPDIR}/php-cs-fixer/composer.json" "${TMPDIR}/composer.json.orig"
+composer -d "${TMPDIR}/php-cs-fixer" config platform.php "${OLDEST_PHP}"
 composer -d "${TMPDIR}/php-cs-fixer" update --no-scripts
+# Drop the override again and refresh only the content-hash, so the lock matches upstream composer.json
+cp "${TMPDIR}/composer.json.orig" "${TMPDIR}/php-cs-fixer/composer.json"
+composer -d "${TMPDIR}/php-cs-fixer" update --lock --no-install --no-scripts
 cp "${TMPDIR}/php-cs-fixer/composer.lock" "${PACKAGE_DIR}/composer.lock"
 
 # update package.nix version, hash and vendorHash
