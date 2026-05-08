From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] nixos/tests/home-assistant: restrict components that cause errors
Date: Fri, 08 May 2026 23:41:54 +0000
Message-ID: <518219.patch.c0e963072706@nixpkgs.nixlore.dev>
In-Reply-To: <518219@nixpkgs.nixlore.dev>
References: <518219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518219/commits/c0e963072706254b24fdd8c59b60ba1796d6001b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the test more robust and even fixes problems  when during the
test home-assistant wants to do one of the following:

- call into bluez via dbus activation
- retrieve alerts from alerts.home-assistant.io:443

To that end we split up the default_config into its constituents and opt
out of some that we don't want to actively test, because it would
increase the dependency closure unnecessarily.
---
 nixos/tests/home-assistant.nix | 35 ++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index feb464b33ade..bc9c173f04d6 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -11,7 +11,10 @@ in
   meta.maintainers = lib.teams.home-assistant.members;
 
   nodes.hass =
-    { pkgs, ... }:
+    {
+      pkgs,
+      ...
+    }:
     {
       services.postgresql = {
         enable = true;
@@ -24,6 +27,9 @@ in
         ];
       };
 
+      # required for dbus activation in the bluetooth component
+      hardware.bluetooth.enable = true;
+
       services.home-assistant = {
         enable = true;
         inherit configDir;
@@ -77,9 +83,30 @@ in
           # configure the recorder component to use the postgresql db
           recorder.db_url = "postgresql://@/hass";
 
-          # without these some components that are loaded anyway fail to find
-          # their dependencies
-          default_config = { };
+          # this is effecitvely default_config (2026.5.0), but with components
+          # skipped that would cause ERRORs in the sandbox
+          bluetooth = { };
+          cloud = { };
+          conversation = { };
+          dhcp = { };
+          energy = { };
+          file = { };
+          # Requires go2rtc service
+          # go2rtc = { };
+          history = { };
+          # Requires DNS and HTTP queries
+          # homeassistant_alerts = { };
+          logbook = { };
+          media_source = { };
+          mobile_app = { };
+          my = { };
+          ssdp = { };
+          stream = { };
+          sun = { };
+          usage_prediction = { };
+          usb = { };
+          webhook = { };
+          zeroconf = { };
 
           # include some popular integrations, that absolutely shouldn't break
           knx = { };
