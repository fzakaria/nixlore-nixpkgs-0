From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: use cacert bundle instead of vendored CA bundle
Date: Mon, 09 Nov 2026 18:56:30 +0000
Message-ID: <585636.patch.a4dbf4dc9dbb@nixpkgs.nixlore.dev>
In-Reply-To: <585636@nixpkgs.nixlore.dev>
References: <585636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585636/commits/a4dbf4dc9dbbc3425115e2d60111371f4886001f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 688700cf6529a284973b5f3efb3da0a9557afa47)
---
 pkgs/by-name/ma/matomo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 64c9576ab3c3..b3e374b3f23e 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  cacert,
   php,
   nixosTests,
   nix-update-script,
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
     mkdir -p $out/share
     cp -ra * $out/share/
+    rm $out/share/vendor/composer/ca-bundle/res/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/vendor/composer/ca-bundle/res/cacert.pem
     # tmp/ is created by matomo in PIWIK_USER_PATH
     rmdir $out/share/tmp
     # config/ needs to be accessed by PIWIK_USER_PATH anyway
@@ -66,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     "misc/cron/archive.sh"
     "plugins/GeoIp2/config/config.php"
     "plugins/Installation/FormDatabaseSetup.php"
+    "vendor/composer/ca-bundle/res/cacert.pem"
     "vendor/pear/archive_tar/sync-php4"
     "vendor/szymach/c-pchart/coverage.sh"
     "vendor/matomo/matomo-php-tracker/run_tests.sh"
