From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: update component packages
Date: Tue, 17 Nov 2026 03:29:18 +0000
Message-ID: <589296.patch.ebf6246a7bfd@nixpkgs.nixlore.dev>
In-Reply-To: <589296@nixpkgs.nixlore.dev>
References: <589296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589296/commits/ebf6246a7bfd8a6133b45355b0a0b162a2fb1715
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/component-packages.nix     | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index a5803a7f5e29..0e76924a9c76 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1189,9 +1189,14 @@
         chess-com-api
       ];
     "chirpstack" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
         chirpstack-api
-      ]; # missing inputs: lorawan-connection lorawan-connection
+        lorawan-connection
+        lorawan-connection
+      ]
+      ++ lorawan-connection.optional-dependencies.chirpstack;
     "cielo_home" =
       ps: with ps; [
         cielo-connect-api
@@ -4345,7 +4350,8 @@
       ];
     "lorawan" =
       ps: with ps; [
-      ]; # missing inputs: lorawan-connection
+        lorawan-connection
+      ];
     "lovelace" =
       ps: with ps; [
       ];
@@ -6655,7 +6661,8 @@
       ];
     "sensecap_lorawan" =
       ps: with ps; [
-      ]; # missing inputs: lorawan-connection sensecap-lorawan
+        lorawan-connection
+      ]; # missing inputs: sensecap-lorawan
     "sensibo" =
       ps: with ps; [
         pysensibo
@@ -7718,8 +7725,13 @@
         ttn-client
       ];
     "thethingsnetwork_lorawan" =
-      ps: with ps; [
-      ]; # missing inputs: lorawan-connection lorawan-connection
+      ps:
+      with ps;
+      [
+        lorawan-connection
+        lorawan-connection
+      ]
+      ++ lorawan-connection.optional-dependencies.tts;
     "thingspeak" =
       ps: with ps; [
         thingspeak
@@ -8963,6 +8975,7 @@
     "chacon_dio"
     "chef_iq"
     "chess_com"
+    "chirpstack"
     "cielo_home"
     "citybikes"
     "clicksend_tts"
@@ -9397,6 +9410,7 @@
     "london_underground"
     "lookin"
     "loqed"
+    "lorawan"
     "lovelace"
     "luci"
     "luftdaten"
@@ -9855,6 +9869,7 @@
     "thermobeacon"
     "thermopro"
     "thethingsnetwork"
+    "thethingsnetwork_lorawan"
     "thread"
     "threema"
     "threshold"
