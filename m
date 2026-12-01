From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/network-interfaces-systemd: convert route options to networkd types
Date: Tue, 01 Dec 2026 10:40:10 +0000
Message-ID: <596051.patch.bfba16c041a8@nixpkgs.nixlore.dev>
In-Reply-To: <596051@nixpkgs.nixlore.dev>
References: <596051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596051/commits/bfba16c041a8d54270c0e70f79467eb2986c4e43
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tasks/network-interfaces-systemd.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 6b86fb704334..a3f141bc371b 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -118,7 +118,7 @@ let
               Destination = "${route.address}/${toString route.prefixLength}";
             })
             (mkIf (route.options ? fastopen_no_cookie) {
-              FastOpenNoCookie = route.options.fastopen_no_cookie;
+              FastOpenNoCookie = route.options.fastopen_no_cookie == "1";
             })
             (mkIf (route.via != null) {
               Gateway = route.via;
@@ -130,10 +130,10 @@ let
               GatewayOnLink = true;
             })
             (mkIf (route.options ? initrwnd) {
-              InitialAdvertisedReceiveWindow = route.options.initrwnd;
+              InitialAdvertisedReceiveWindow = toInt route.options.initrwnd;
             })
             (mkIf (route.options ? initcwnd) {
-              InitialCongestionWindow = route.options.initcwnd;
+              InitialCongestionWindow = toInt route.options.initcwnd;
             })
             (mkIf (route.options ? pref) {
               IPv6Preference = route.options.pref;
@@ -142,7 +142,7 @@ let
               MTUBytes = route.options.mtu;
             })
             (mkIf (route.options ? metric) {
-              Metric = route.options.metric;
+              Metric = toInt route.options.metric;
             })
             (mkIf (route.options ? src) {
               PreferredSource = route.options.src;
@@ -151,7 +151,7 @@ let
               Protocol = route.options.protocol;
             })
             (mkIf (route.options ? quickack) {
-              QuickAck = route.options.quickack;
+              QuickAck = route.options.quickack == "1";
             })
             (mkIf (route.options ? scope) {
               Scope = route.options.scope;
@@ -165,9 +165,6 @@ let
             (mkIf (route.options ? advmss) {
               TCPAdvertisedMaximumSegmentSize = route.options.advmss;
             })
-            (mkIf (route.options ? ttl-propagate) {
-              TTLPropagate = route.options.ttl-propagate == "enabled";
-            })
           ]
         );
         networkConfig.IPv6PrivacyExtensions = "kernel";
@@ -275,7 +272,12 @@ in
           assertion = local == null;
           message = "networking.fooOverUDP.${n}.local is not supported by networkd.";
         }
-      );
+      )
+      ++ forEach interfaces (i: {
+        # networkd has ignored TTLPropagate= since systemd 256.
+        assertion = all (route: !(route.options ? ttl-propagate)) (interfaceRoutes i);
+        message = "The route option ttl-propagate on networking.interfaces.${i.name} is not supported by networkd.";
+      });
 
       networking.dhcpcd.enable = mkDefault false;
 
