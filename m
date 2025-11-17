From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant: reduce dependencies
Date: Mon, 17 Nov 2025 03:01:59 +0000
Message-ID: <462455.patch.d6d7102a4bba@nixpkgs.nixlore.dev>
In-Reply-To: <462455@nixpkgs.nixlore.dev>
References: <462455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462455/commits/d6d7102a4bbabbb5a4028c9567e16df03edc640b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 13 +++----------
 pkgs/servers/home-assistant/tests.nix   | 10 +++++++---
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index e13ae67adf8f..7483b9cfa632 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -376,7 +376,6 @@ python.pkgs.buildPythonApplication rec {
   dependencies = with python.pkgs; [
     # Only packages required in pyproject.toml
     aiodns
-    aiofiles
     aiohasupervisor
     aiohttp
     aiohttp-asyncmdnsresolver
@@ -396,28 +395,20 @@ python.pkgs.buildPythonApplication rec {
     cronsim
     cryptography
     fnv-hash-fast
-    ha-ffmpeg
     hass-nabucasa
-    hassil
     home-assistant-bluetooth
-    home-assistant-intents
     httpx
     ifaddr
     jinja2
     lru-dict
-    mutagen
-    numpy
     orjson
     packaging
     pillow
     propcache
     psutil-home-assistant
     pyjwt
-    pymicro-vad
     pyopenssl
-    pyspeex-noise
     python-slugify
-    pyturbojpeg
     pyyaml
     requests
     securetar
@@ -467,8 +458,10 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ lib.concatMap (component: getPackages component python.pkgs) [
       # some components are needed even if tests in tests/components are disabled
-      "default_config"
+      "assist_pipeline"
+      "frontend"
       "hue"
+      "mobile_app"
     ];
 
   pytestFlags = [
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 19d31b0c774a..08458c2fb5fa 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -9,6 +9,9 @@ let
   # some components' tests have additional dependencies
   extraCheckInputs = with home-assistant.python.pkgs; {
     axis = getComponentDeps "deconz";
+    emulated_hue = [
+      defusedxml
+    ];
     homeassistant_connect_zbt2 = getComponentDeps "zha";
     gardena_bluetooth = getComponentDeps "husqvarna_automower_ble";
     govee_ble = [
@@ -29,6 +32,9 @@ let
     raspberry_pi = [
       rpi-bad-power
     ];
+    rss_feed_template = [
+      defusedxml
+    ];
     shelly = [
       pyswitchbot
     ];
@@ -42,9 +48,7 @@ let
     xiaomi_miio = [
       arrow
     ];
-    zeroconf = [
-      aioshelly
-    ];
+    zeroconf = getComponentDeps "shelly";
     zha = [
       pydeconz
     ];
