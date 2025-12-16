From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] nixos/nextcloud: fix unbounded regex match
Date: Tue, 16 Dec 2025 21:41:43 +0000
Message-ID: <471466.patch.1f51a9de1e85@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/1f51a9de1e85bab221fa63fac92a3ed94dae2a4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gixy.io/plugins/unanchored_regex/
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b334dc3e4fab..aa672483f1f3 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1716,7 +1716,7 @@ in
                 return 404;
               '';
             };
-            "~ \\.php(?:$|/)" = {
+            "~ ^/.*\\.php(?:$|/)" = {
               priority = 500;
               extraConfig = ''
                 # legacy support (i.e. static files and directories in cfg.package)
