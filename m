From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support/php: do not install .bat files, even on WSL
Date: Sun, 07 Dec 2025 20:40:46 +0000
Message-ID: <468779.patch.ba0ca0346355@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779/commits/ba0ca0346355d69000a4d4163800ab11523cbd5c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3623153937
---
 doc/release-notes/rl-2605.section.md                           | 2 ++
 pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash | 1 +
 pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash | 1 +
 3 files changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index e057adfcc8f3..cd30a54ce02a 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -14,6 +14,8 @@
 - `kanata` now requires `karabiner-dk` version 6.0+ or later.
   The package has been updated to use the new `karabiner-dk` package and the `darwinDriver` output stays at the version defined in the package.
 
+- To help ensure reproducibility, `phpPackages.buildComposerProject` and `phpPackages.buildComposerProject2` no longer generate `.bat` files, even on Windows and Windows Subsystem for Linux machines. This can result to a change in packages' `vendorHash` if the `vendorHash` was generated on Windows/WSL.
+
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
 
 - `asio` (standalone version of `boost::asio`) has been updated from 1.24.0 to 1.36.0. Some breaking changes were introduced between these
diff --git a/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
index 82d8aa20bca3..1cc1bf11edea 100644
--- a/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
@@ -15,6 +15,7 @@ setComposerRootVersion() {
 
 setComposerEnvVariables() {
     echo -e "\e[32mSetting some required environment variables for Composer...\e[0m"
+    export COMPOSER_BIN_COMPAT=proxy # Do not install .bat files, even on WSL.
     export COMPOSER_MIRROR_PATH_REPOS=1
     export COMPOSER_CACHE_DIR=/dev/null
     export COMPOSER_HTACCESS_PROTECT=0
diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index bec552bfaa46..b2685af0ee96 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -12,6 +12,7 @@ setComposerRootVersion() {
 
 setComposerEnvVariables() {
   echo -e "\e[32mSetting some required environment variables for Composer...\e[0m"
+  export COMPOSER_BIN_COMPAT=proxy # Do not install .bat files, even on WSL.
   export COMPOSER_MIRROR_PATH_REPOS=1
   export COMPOSER_HTACCESS_PROTECT=0
   export COMPOSER_FUND=0
