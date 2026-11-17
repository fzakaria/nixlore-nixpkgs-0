From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/pelican-panel: add plugin support
Date: Tue, 17 Nov 2026 18:30:17 +0000
Message-ID: <589604.patch.7ba8d7aeec37@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/7ba8d7aeec374e01fdd635e9e54679a258614c2f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 9354befbb36e..1d306e3da0ad 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -382,10 +382,23 @@ in
             requires = [ "pelican-setup.service" ];
             wantedBy = [ "multi-user.target" ];
 
+            path = with pkgs; [
+              php
+              php.packages.composer
+              git
+              unzip
+            ];
+
+            environment = {
+              COMPOSER_HOME = "/var/lib/pelican/.composer";
+              COMPOSER_CACHE_DIR = "/var/cache/pelican/composer";
+            };
+
             serviceConfig = {
               User = cfg.user;
               Group = cfg.group;
               WorkingDirectory = "${cfg.stateDir}/www";
+              CacheDirectory = "pelican/composer";
               ExecStart = "${getExe cfg.phpPackage} artisan queue:work --tries=3";
               Restart = "on-failure";
               RestartSec = "5s";
