From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: fix composer hashes, unmark 2 packages as broken
Date: Sun, 07 Dec 2025 20:40:47 +0000
Message-ID: <468779.patch.2bab15ac65f4@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779/commits/2bab15ac65f402d253b09c4b95dcd7b53574faa3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baikal/package.nix                            | 4 +---
 pkgs/by-name/ps/psysh/package.nix                             | 4 +---
 .../php-packages/composer-local-repo-plugin/default.nix       | 2 +-
 .../php-packages/cyclonedx-php-composer/default.nix           | 2 +-
 4 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
index 08103ccf5225..1bc4ba25aa6e 100644
--- a/pkgs/by-name/ba/baikal/package.nix
+++ b/pkgs/by-name/ba/baikal/package.nix
@@ -14,14 +14,12 @@ php.buildComposerProject2 (finalAttrs: {
   };
   # It doesn't provide a composer.lock file, we have to generate manually.
   composerLock = ./composer.lock;
-  vendorHash = "sha256-dYg7cULL4gquR5EenA0lD9ZC9Ge4qNwFFDNhELKgSso=";
+  vendorHash = "sha256-HLt4oaKXkbuBg/GL+GU6MKY+4ITctjplFxpu9ewgsaE=";
 
   meta = {
     description = "Lightweight CalDAV+CardDAV server that offers an extensive web interface with easy management of users, address books and calendars";
     homepage = "https://sabre.io/baikal/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ wrvsrx ];
-    # vendorHash non-reproducible
-    broken = true;
   };
 })
diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
index a286afa171f5..ec02b3873723 100644
--- a/pkgs/by-name/ps/psysh/package.nix
+++ b/pkgs/by-name/ps/psysh/package.nix
@@ -45,7 +45,7 @@ php.buildComposerProject2 (finalAttrs: {
       composer update --lock --no-install
     '';
 
-    vendorHash = "sha256-8l5bQ+VnLOtPUspMN1f+iXo7LldPTuYqyrAeW2aVoH8=";
+    vendorHash = "sha256-OFfs/xzBRn1A4hrEIPoU3HEIIMl4W54bHfYT8IaLHLc=";
   };
 
   doInstallCheck = true;
@@ -58,7 +58,5 @@ php.buildComposerProject2 (finalAttrs: {
     mainProgram = "psysh";
     license = lib.licenses.mit;
     homepage = "https://psysh.org/";
-    # `composerVendor` doesn't build
-    broken = true;
   };
 })
diff --git a/pkgs/development/php-packages/composer-local-repo-plugin/default.nix b/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
index f3f70e9c4e09..bac61be363c9 100644
--- a/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
+++ b/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
@@ -19,7 +19,7 @@ php.buildComposerWithPlugin {
   };
 
   composerLock = ./composer.lock;
-  vendorHash = "sha256-SL3HiYTVaUwcEfnRO932MWgOP1VRkxTl3lxLbW0qiTY=";
+  vendorHash = "sha256-WpssnMmPWh76545667aCjwcRxBzn96Lf4mW/RSt813U=";
 
   meta = {
     changelog = "https://github.com/nix-community/composer-local-repo-plugin/releases/tag/${version}";
diff --git a/pkgs/development/php-packages/cyclonedx-php-composer/default.nix b/pkgs/development/php-packages/cyclonedx-php-composer/default.nix
index fb88cca7c82d..5ffa88b1b551 100644
--- a/pkgs/development/php-packages/cyclonedx-php-composer/default.nix
+++ b/pkgs/development/php-packages/cyclonedx-php-composer/default.nix
@@ -19,7 +19,7 @@ php.buildComposerWithPlugin {
   };
 
   composerLock = ./composer.lock;
-  vendorHash = "sha256-QPlHWXXksetNSsv3olmCtPA/VsFVPV09rYQEsPezZoE=";
+  vendorHash = "sha256-Uk7bT5NmobiUnOI4mSTQsRRiH8E9dLlU+en7IsIbI8M=";
 
   meta = {
     changelog = "https://github.com/CycloneDX/cyclonedx-php-composer/releases/tag/v${version}";
