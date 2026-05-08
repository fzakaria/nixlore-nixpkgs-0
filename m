From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] nixos/home-assistant: support packet capure in dhcp component
Date: Fri, 08 May 2026 23:41:50 +0000
Message-ID: <518219.patch.243e97f81633@nixpkgs.nixlore.dev>
In-Reply-To: <518219@nixpkgs.nixlore.dev>
References: <518219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518219/commits/243e97f81633966926a870e3ae88af81d2cf9812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes aiodhcpwatcher complaining about missing CAP_NET_RAW or root
access. For packet capture it relies on scapy, which uses the AF_PACKET
socket type.

The dhcp component is part of default_config, so we match on the parent
component too, because we don't inspect its dependencies.
---
 .../services/home-automation/home-assistant.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index ec8a755269b0..427c1b641900 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -199,6 +199,10 @@ let
     "xiaomi_ble"
     "yalexs_ble"
   ];
+  componentsUsingPacketCapture = [
+    "default_config" # includes dhcp
+    "dhcp"
+  ];
   componentsUsingPing = [
     # Components that require the capset syscall for the ping wrapper
     "ping"
@@ -922,6 +926,10 @@ in
               "CAP_NET_ADMIN"
               "CAP_NET_RAW"
             ]
+            ++ optionals (any useComponent componentsUsingPacketCapture) [
+              # Raw packet capture using AF_PACKET
+              "CAP_NET_RAW"
+            ]
             ++ optionals (useComponent "emulated_hue") [
               # Alexa looks for the service on port 80
               # https://www.home-assistant.io/integrations/emulated_hue
@@ -1010,6 +1018,9 @@ in
           ]
           ++ optionals (any useComponent componentsUsingBluetooth) [
             "AF_BLUETOOTH"
+          ]
+          ++ optionals (any useComponent componentsUsingPacketCapture) [
+            "AF_PACKET"
           ];
           RestrictNamespaces = true;
           RestrictRealtime = true;
