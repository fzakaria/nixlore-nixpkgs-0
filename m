From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/flarum: create storage/logs
Date: Tue, 13 Oct 2026 09:28:09 +0000
Message-ID: <573541.patch.309ef8f054ca@nixpkgs.nixlore.dev>
In-Reply-To: <573541@nixpkgs.nixlore.dev>
References: <573541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573541/commits/309ef8f054ca13ed99085fd31495bfe1995eb99c
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/flarum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index b75e7a4fd2ae..abc4d8de8633 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -355,7 +355,7 @@ in
       path = [ config.services.phpfpm.phpPackage ];
       script = ''
         mkdir -p ${cfg.stateDir}/{extensions,public/assets/avatars}
-        mkdir -p ${cfg.stateDir}/storage/{cache,formatter,sessions,views}
+        mkdir -p ${cfg.stateDir}/storage/{cache,formatter,logs,sessions,views}
         cd ${cfg.stateDir}
         cp -f ${cfg.package}/share/php/flarum/{extend.php,site.php,flarum} .
         ln -sf ${cfg.package}/share/php/flarum/vendor .
