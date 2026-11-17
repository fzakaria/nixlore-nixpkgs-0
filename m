From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/pelican-panel: use stateDir for composer home
Date: Tue, 17 Nov 2026 18:30:23 +0000
Message-ID: <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/1d95324e7a5fddf22bad6a06e98e904276f6a0a2
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index aaddfe805787..00d1f2c901a9 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -444,7 +444,7 @@ in
             ];
 
             environment = {
-              COMPOSER_HOME = "/var/lib/pelican/.composer";
+              COMPOSER_HOME = "${cfg.stateDir}/.composer";
               COMPOSER_CACHE_DIR = "/var/cache/pelican/composer";
             };
 
