From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tt-rss: use php84
Date: Sun, 18 Oct 2026 21:52:26 +0000
Message-ID: <575759.patch.6363a86317cd@nixpkgs.nixlore.dev>
In-Reply-To: <575759@nixpkgs.nixlore.dev>
References: <575759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575759/commits/6363a86317cddc310ce7ceb0f03d17b00af5da07
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the test fails with

    machine # [   10.916519] tt-rss[800]: [21:47:40/800] Migration finished, current version: 151
    machine # [   10.927926] tt-rss[800]: [21:47:40/800] !! Fatal error: The predefined locally scoped $http_response_header variable is deprecated, call http_get_last_response_headers() instead (plugins.local/feediron/init.php:426)
---
 nixos/modules/services/web-apps/tt-rss.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index eb33661a8637..14b6665b9f4b 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -479,8 +479,8 @@ in
 
       phpPackage = lib.mkOption {
         type = lib.types.package;
-        default = pkgs.php;
-        defaultText = "pkgs.php";
+        default = pkgs.php84;
+        defaultText = "pkgs.php84";
         description = ''
           php package to use for php fpm and update daemon.
         '';
