From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mihomo: add missing permissions for TUN
Date: Sat, 30 May 2026 19:53:03 +0000
Message-ID: <526101.patch.71af23eec27a@nixpkgs.nixlore.dev>
In-Reply-To: <526101@nixpkgs.nixlore.dev>
References: <526101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526101/commits/71af23eec27adfc13eab4761d057909c662fadde
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex:gpt-5.5
---
 nixos/modules/services/networking/mihomo.nix | 21 +++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index ccafcacb0efc..584a6ef0e90b 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -67,6 +67,25 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    security.polkit = lib.mkIf (cfg.tunMode && config.services.resolved.enable) {
+      enable = lib.mkDefault true;
+      extraConfig = ''
+        // systemd-resolved access for Mihomo TUN DNS setup
+        polkit.addRule(function(action, subject) {
+          var actions = [
+            "org.freedesktop.resolve1.revert",
+            "org.freedesktop.resolve1.set-default-route",
+            "org.freedesktop.resolve1.set-dns-servers",
+            "org.freedesktop.resolve1.set-domains",
+          ];
+
+          if (actions.indexOf(action.id) >= 0 && subject.user == "mihomo") {
+            return polkit.Result.YES;
+          }
+        });
+      '';
+    };
+
     ### systemd service
     systemd.services."mihomo" = {
       description = "Mihomo daemon, A rule-based proxy in Go.";
@@ -118,7 +137,7 @@ in
       // lib.optionalAttrs cfg.tunMode {
         PrivateDevices = false;
         PrivateUsers = false;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK";
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
       };
     };
   };
