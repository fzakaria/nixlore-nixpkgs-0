From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg.portal.wlr: fix screensharing chooser_cmd
Date: Fri, 21 Nov 2025 14:57:18 +0000
Message-ID: <463774.patch.3a57a654c34f@nixpkgs.nixlore.dev>
In-Reply-To: <463774@nixpkgs.nixlore.dev>
References: <463774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463774/commits/3a57a654c34f3e913f180c073f9a730af24038ae
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in settings

See: https://github.com/emersion/xdg-desktop-portal-wlr/issues/350
---
 nixos/modules/config/xdg/portals/wlr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/xdg/portals/wlr.nix b/nixos/modules/config/xdg/portals/wlr.nix
index 076dbda7e37d..a5997adb803a 100644
--- a/nixos/modules/config/xdg/portals/wlr.nix
+++ b/nixos/modules/config/xdg/portals/wlr.nix
@@ -47,7 +47,7 @@ in
             exec_before = "disable_notifications.sh";
             exec_after = "enable_notifications.sh";
             chooser_type = "simple";
-            chooser_cmd = "''${pkgs.slurp}/bin/slurp -f %o -or";
+            chooser_cmd = "''${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
           };
         }
       '';
