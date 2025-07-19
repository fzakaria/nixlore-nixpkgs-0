From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] nixos/systemd: set DefaultLimitCORE in systemd.settings.Manager explicitly
Date: Sat, 19 Jul 2025 15:33:57 +0000
Message-ID: <426692.patch.69e833f18799@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/69e833f187993396b1bcaf0fc8792497fe95c9d6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index dc8072521715..9f7a5b57916a 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -424,6 +424,15 @@ in
       '';
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
+        options = {
+          DefaultLimitCORE = mkOption {
+            type = types.nullOr types.str;
+            default = "infinity";
+            description = ''
+              Default for the maximum size of core files created by services.
+            '';
+          };
+        };
       };
       example = {
         WatchdogDevice = "/dev/watchdog";
@@ -605,7 +614,6 @@ in
             DefaultBlockIOAccounting=yes
             DefaultIPAccounting=yes
           ''}
-          DefaultLimitCORE=infinity
           ${attrsToSection cfg.settings.Manager}
         '';
 
