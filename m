From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/resolved: optionalAttrs for networkmanager and firewall sets
Date: Tue, 07 Apr 2026 19:24:15 +0000
Message-ID: <507695.patch.ff76b17be855@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/ff76b17be8553423f80dc45e2de4c8609198f9c8
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolved.nix sets networking.networkmanager.dns and
nix.firewall.extraNftablesRules, defined in other modules.
---
 nixos/modules/system/boot/resolved.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 6760dab044e9..8e40c5d47db0 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   utils,
   ...
 }:
@@ -220,19 +221,23 @@ in
         }
       ) cfg.dnsDelegates;
 
-      # If networkmanager is enabled, ask it to interface with resolved.
-      networking.networkmanager.dns = "systemd-resolved";
-
       # Since we explicitly provide a resolv.conf, disable resolvconf
       networking.resolvconf.enable = false;
 
       # ... but we still set the package for correct compatibility.
       networking.resolvconf.package = config.systemd.package;
 
+    })
+
+    # If networkmanager is enabled, ask it to interface with resolved.
+    (lib.optionalAttrs (options ? networking.networkmanager) {
+      networking.networkmanager.dns = "systemd-resolved";
+    })
+
+    (lib.optionalAttrs (options ? nix.firewall) {
       nix.firewall.extraNftablesRules = [
         "ip daddr { 127.0.0.53, 127.0.0.54 } udp dport 53 accept comment \"systemd-resolved listening IPs\""
       ];
-
     })
 
     (mkIf config.boot.initrd.services.resolved.enable {
