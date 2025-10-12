From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Sun, 12 Oct 2025 23:45:19 +0000
Message-ID: <451501.patch.29a3e7a11140@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501/commits/29a3e7a111401578ef7662f811af35bce76d5019
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index bf0e5a2e5989..66ad1fdc25ac 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -172,6 +172,11 @@ in
           '';
       };
       nextcloud = {
+        extraApps = {
+          inherit (config.services.nextcloud.package.packages.apps)
+            notify_push
+            ;
+        };
         settings.trusted_proxies = lib.mkIf cfg.bendDomainToLocalhost [
           "127.0.0.1"
           "::1"
