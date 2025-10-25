From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: make extraApps.notify_push overridable
Date: Sat, 25 Oct 2025 03:44:12 +0000
Message-ID: <455437.patch.e1e3b04081ad@nixpkgs.nixlore.dev>
In-Reply-To: <455437@nixpkgs.nixlore.dev>
References: <455437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455437/commits/e1e3b04081ad109bc7075a502efd7507b8380a69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index 66ad1fdc25ac..75329e9c6a4a 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -173,9 +173,7 @@ in
       };
       nextcloud = {
         extraApps = {
-          inherit (config.services.nextcloud.package.packages.apps)
-            notify_push
-            ;
+          notify_push = lib.mkDefault config.services.nextcloud.package.packages.apps.notify_push;
         };
         settings.trusted_proxies = lib.mkIf cfg.bendDomainToLocalhost [
           "127.0.0.1"
