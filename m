From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Sat, 05 Sep 2026 14:37:43 +0000
Message-ID: <560221.patch.1a3473cd2d97@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221/commits/1a3473cd2d97e8d9e949668594ee90b9e1fb6c8a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../services/networking/networkmanager.nix    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 06052496d6e4..2680f1e78947 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -474,6 +474,16 @@ in
           '';
         };
       };
+
+      checkForDnsmasq = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to check if both NetworkManager and dnsmasq are enabled
+          simultaneously. This is often a mistake, as NetworkManager runs its
+          own dnsmasq instance, but there are use-cases that need both.
+        '';
+      };
     };
   };
 
@@ -549,6 +559,17 @@ in
       }
     ];
 
+    warnings =
+      lib.lists.optional
+        (
+          cfg.checkForDnsmasq
+          && cfg.dns == "dnsmasq"
+          && config.services.dnsmasq.enable
+          # setting port to 0 disables DNS functionality, and leaves only DHCP and/or TFTP enabled
+          && lib.toList (config.services.dnsmasq.settings.port or 53) != [ 0 ]
+        )
+        ''You probably don't want to enable both `services.dnsmasq` and `networking.networkmanager.dns = "dnsmasq"` at the same time, as NetworkManager runs its own instance of dnsmasq which may conflict with the systemd unit created by `services.dnsmasq`. You can disable this warning using the `networking.networkmanager.checkForDnsmasq` option.'';
+
     hardware.wirelessRegulatoryDatabase = true;
 
     environment.etc = {
