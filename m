From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbox: add gunicornArgs
Date: Tue, 18 Nov 2025 11:07:55 +0000
Message-ID: <462861.patch.c9365b49981a@nixpkgs.nixlore.dev>
In-Reply-To: <462861@nixpkgs.nixlore.dev>
References: <462861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462861/commits/c9365b49981a8b7ef04c2b5eb893b954849c458c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configurable cli args for gunicorn
---
 nixos/modules/services/web-apps/netbox.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 440c0e89a389..f49b8271928d 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -106,6 +106,16 @@ in
       example = "/run/netbox/netbox.sock";
     };
 
+    gunicornArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "extra args for gunicorn when serving netbox";
+      example = [
+        "--workers"
+        "9"
+      ];
+    };
+
     package = lib.mkOption {
       type = lib.types.package;
       default =
@@ -362,7 +372,8 @@ in
                   else
                     "${cfg.listenAddress}:${toString cfg.port}"
                 } \
-                --pythonpath ${pkg}/opt/netbox/netbox
+                --pythonpath ${pkg}/opt/netbox/netbox \
+                ${lib.concatStringsSep " " cfg.gunicornArgs}
             '';
             PrivateTmp = true;
             TimeoutStartSec = lib.mkDefault "5min";
