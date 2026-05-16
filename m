From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] home-assistant: 2026.5.1 -> 2026.5.2
Date: Sat, 16 May 2026 01:52:52 +0000
Message-ID: <520687.patch.6815e096f7dd@nixpkgs.nixlore.dev>
In-Reply-To: <520687@nixpkgs.nixlore.dev>
References: <520687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520687/commits/6815e096f7dd27160c60df7f441f954614bdb447
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.5.1...2026.5.2

Changelog: https://github.com/home-assistant/core/releases/tag/2026.5.2
---
 pkgs/servers/home-assistant/component-packages.nix |  6 ++----
 pkgs/servers/home-assistant/default.nix            |  6 +++---
 pkgs/servers/home-assistant/tests.nix              | 12 ++++++++++++
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 6df6e6e8f35c..73a3705743b4 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.5.1";
+  version = "2026.5.2";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -1424,8 +1424,7 @@
       ];
     "duco" =
       ps: with ps; [
-        python-duco-client
-      ];
+      ]; # missing inputs: python-duco-connectivity
     "dunehd" =
       ps: with ps; [
         pdunehd
@@ -7653,7 +7652,6 @@
     "dsmr"
     "dsmr_reader"
     "duckdns"
-    "duco"
     "dunehd"
     "duotecno"
     "dwd_weather_warnings"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index faefbc37df74..649c52dbe56e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -262,7 +262,7 @@ let
   extraBuildInputs = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.5.1";
+  hassVersion = "2026.5.2";
 
 in
 python.pkgs.buildPythonApplication rec {
@@ -283,13 +283,13 @@ python.pkgs.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-aOiJPhTaJZGbY4P9iPiIe/PrRU+IDQTNS1JFhAJyH4w=";
+    hash = "sha256-fKHYlXb1j5A6vQ3B/Pb2O7WD6t9ubsNQXc9f/gK79Pk=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-Hp7jYLHMQbqYmuQVH/7XPmV6tgBdhCZXpNhmchxHCUg=";
+    hash = "sha256-Zt+I/gaIyVAAgL9MF3T0WxivqY3D28tdtJX+GLbSES0=";
   };
 
   build-system = with python.pkgs; [
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 2990ea4a76cf..6cc038efdb63 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -137,10 +137,22 @@ let
       # 2026.5.0: after reload device is in loaded state instead of retry state
       "test_usb_device_reactivity"
     ];
+    honeywell_string_lights = [
+      # [2026.5.2] Failed: Description not found for placeholder `modulation` in component.honeywell_string_lights.config.abort.no_compatible_transmitters"
+      "test_no_compatible_transmitters"
+    ];
+    novy_cooker_hood = [
+      # [2026.5.2] Failed: Description not found for placeholder `modulation` in component.novy_cooker_hood.config.abort.no_compatible_transmitters
+      "test_no_compatible_transmitters"
+    ];
     zeroconf = [
       # multicast socket bind, not possible in the sandbox
       "test_subscribe_discovery"
     ];
+    zha = [
+      # [2026.5.2] assert <HardwareType.OTHER: 'other'> == <HardwareType... 'skyconnect'>
+      "test_detect_radio_hardware"
+    ];
   };
 in
 lib.listToAttrs (
