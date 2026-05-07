From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: align dependencies with container install
Date: Thu, 07 May 2026 14:46:27 +0000
Message-ID: <517711.patch.3538b5a9e451@nixpkgs.nixlore.dev>
In-Reply-To: <517711@nixpkgs.nixlore.dev>
References: <517711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517711/commits/3538b5a9e45196b2c1363d1a8ed8242460064f53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we derived the dependency list from wheel metadata generated
from pyproject.toml it was incomplete. The Dockerfile revealed that
the more complete dependency set from requirements.txt is what actually
gets installed.

In effect we now provide all entity platform dependencies by default,
which causes fewer issues to default installs. It also significantly
reduces the number of extra dependencies we need to pass to component
tests.

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/servers/home-assistant/default.nix |  16 +++-
 pkgs/servers/home-assistant/tests.nix   | 104 ++----------------------
 2 files changed, 19 insertions(+), 101 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 2e4c394b2ea5..d22a0639d3b0 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -332,7 +332,10 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   dependencies = with python.pkgs; [
-    # Only packages required in pyproject.toml
+    # Mirror what gets installed for Home Assistant Container, which means
+    # installing what is in requirements.txt. The PEP517 specification gets
+    # embedded in wheel metadata but only represents a subset.
+    # Proof: https://github.com/home-assistant/core/blob/2026.5.0/Dockerfile#L40
     aiodns
     aiogithubapi
     aiohasupervisor
@@ -354,23 +357,31 @@ python.pkgs.buildPythonApplication rec {
     cronsim
     cryptography
     fnv-hash-fast
+    ha-ffmpeg
     hass-nabucasa
+    hassil
     home-assistant-bluetooth
+    home-assistant-intents
     httpx
     ifaddr
     infrared-protocols
     jinja2
     lru-dict
+    mutagen
     orjson
     packaging
     pillow
     propcache
     psutil-home-assistant
     pyjwt
+    pymicro-vad
     pyopenssl
+    pyspeex-noise
     python-slugify
+    pyturbojpeg
     pyyaml
     requests
+    rf-protocols
     securetar
     sqlalchemy
     standard-aifc
@@ -423,11 +434,8 @@ python.pkgs.buildPythonApplication rec {
     ])
     ++ lib.concatMap (component: getPackages component python.pkgs) [
       # some components are needed even if tests in tests/components are disabled
-      "assist_pipeline"
       "frontend"
       "hue"
-      "mobile_app"
-      "radio_frequency"
     ];
 
   pytestFlags = [
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 560976fff42c..7f8992f7c8bf 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -8,177 +8,87 @@ let
 
   # some components' tests have additional dependencies
   extraCheckInputs = with home-assistant.python.pkgs; {
-    abode = getComponentDeps "camera";
-    agent_dvr = getComponentDeps "camera";
-    air_quality = getComponentDeps "camera" ++ getComponentDeps "conversation";
     alexa = map getComponentDeps [
       "cloud"
       "frontend"
       "stream"
     ];
-    android_ip_webcam = getComponentDeps "camera";
     anthropic = getComponentDeps "ai_task" ++ getComponentDeps "openai_conversation";
     assist_pipeline = getComponentDeps "frontend";
     automation = getComponentDeps "frontend" ++ getComponentDeps "mobile_app";
-    axis = getComponentDeps "camera" ++ getComponentDeps "deconz";
-    blink = getComponentDeps "camera";
+    axis = getComponentDeps "deconz";
     bluetooth = getComponentDeps "switchbot";
     braviatv = getComponentDeps "ssdp";
-    broadlink = getComponentDeps "radio_frequency";
     bthome = getComponentDeps "frontend";
-    buienradar = getComponentDeps "camera";
-    camera = getComponentDeps "conversation" ++ getComponentDeps "stream";
-    canary = getComponentDeps "camera";
-    climate = getComponentDeps "conversation";
-    color_extractor = getComponentDeps "camera" ++ getComponentDeps "conversation";
+    camera = getComponentDeps "stream";
     deconz = getComponentDeps "frontend";
-    demo = getComponentDeps "camera";
-    device_tracker = getComponentDeps "conversation";
-    dialogflow = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
-    dlib_face_detect = getComponentDeps "image_processing";
-    dlib_face_identify = getComponentDeps "image_processing";
-    doorbird = getComponentDeps "camera";
-    dremel_3d_printer = getComponentDeps "camera";
-    elevenlabs = getComponentDeps "tts";
     elkm1 = getComponentDeps "frontend";
-    emulated_hue = getComponentDeps "conversation" ++ [
+    emulated_hue = [
       defusedxml
     ];
-    emulated_kasa = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    environment_canada = getComponentDeps "camera";
-    esphome = getComponentDeps "camera" ++ getComponentDeps "radio_frequency";
-    fan = getComponentDeps "conversation";
-    fish_audio = getComponentDeps "tts";
-    foscam = getComponentDeps "camera";
-    freebox = getComponentDeps "camera";
-    fully_kiosk = getComponentDeps "camera";
     gardena_bluetooth = getComponentDeps "husqvarna_automower_ble";
-    geofency = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
     go2rtc = [
       tqdm
     ];
-    google_assistant = getComponentDeps "conversation";
-    google_assistant_sdk = getComponentDeps "conversation" ++ getComponentDeps "frontend";
-    google_cloud = getComponentDeps "tts";
+    google_assistant_sdk = getComponentDeps "frontend";
     google_drive = getComponentDeps "frontend";
     google_generative_ai_conversation = getComponentDeps "ai_task";
-    google_translate = getComponentDeps "tts";
     govee_ble = [
       ibeacon-ble
     ];
-    gpslogger = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
-    group = getComponentDeps "camera" ++ getComponentDeps "conversation";
     hassio = getComponentDeps "frontend" ++ getComponentDeps "homeassistant_yellow";
-    hikvision = getComponentDeps "camera";
-    homeassistant = getComponentDeps "camera" ++ getComponentDeps "conversation";
     homeassistant_connect_zbt2 = getComponentDeps "zha";
     homeassistant_hardware = getComponentDeps "otbr" ++ getComponentDeps "zha";
     homeassistant_sky_connect = getComponentDeps "zha";
     homeassistant_yellow = getComponentDeps "zha";
-    homekit = getComponentDeps "conversation" ++ getComponentDeps "frontend";
-    homekit_controller = getComponentDeps "camera";
+    homekit = getComponentDeps "frontend";
     http = getComponentDeps "cloud" ++ getComponentDeps "frontend";
-    humidifier = getComponentDeps "conversation";
-    hyperion = getComponentDeps "camera";
-    ifttt = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
-    image_processing = getComponentDeps "conversation";
     intelliclima = getComponentDeps "intellifire";
-    intent = getComponentDeps "conversation";
-    kitchen_sink = getComponentDeps "radio_frequency";
-    light = getComponentDeps "conversation";
-    local_file = getComponentDeps "camera";
-    locative = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
     logbook = getComponentDeps "alexa";
     lovelace = getComponentDeps "frontend" ++ [
       pychromecast
     ];
     lutron_caseta = getComponentDeps "frontend";
-    mailgun = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
-    marytts = getComponentDeps "tts";
     mastodon = map getComponentDeps [
-      "ffmpeg"
       "stream"
-      "tts"
     ];
-    media_player = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    microsoft = getComponentDeps "tts";
-    microsoft_face_detect = getComponentDeps "conversation";
-    microsoft_face_identify = getComponentDeps "conversation";
     miele = getComponentDeps "cloud";
-    mjpeg = getComponentDeps "camera";
     mobile_app = getComponentDeps "frontend";
     mopeka = getComponentDeps "switchbot";
-    motioneye = getComponentDeps "camera";
-    mqtt = getComponentDeps "camera";
-    nest = getComponentDeps "camera" ++ [
+    nest = [
       av
     ];
-    number = getComponentDeps "conversation";
-    ntfy = getComponentDeps "camera" ++ getComponentDeps "tts";
-    octoprint = getComponentDeps "camera";
     ollama = getComponentDeps "ai_task";
-    onboarding = getComponentDeps "tts" ++ [
+    onboarding = [
       pymetno
       radios
       rpi-bad-power
     ];
-    onvif = getComponentDeps "camera";
     open_router = getComponentDeps "ai_task";
-    openai_conversation = getComponentDeps "camera";
-    openalpr_cloud = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    picotts = getComponentDeps "tts";
-    prosegur = getComponentDeps "camera";
-    prusalink = getComponentDeps "camera";
-    push = getComponentDeps "camera";
     raspberry_pi = [
       rpi-bad-power
     ];
     reolink = getComponentDeps "stream";
-    ring = getComponentDeps "camera";
-    roku = getComponentDeps "camera";
     rss_feed_template = [
       defusedxml
     ];
     script = getComponentDeps "frontend" ++ getComponentDeps "mobile_app";
-    sensor = getComponentDeps "camera" ++ getComponentDeps "conversation";
     shelly = getComponentDeps "frontend" ++ getComponentDeps "switchbot";
-    sighthound = getComponentDeps "conversation" ++ getComponentDeps "image_processing";
-    skybell = getComponentDeps "camera";
-    sleep_as_android = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
     songpal = [
       isal
     ];
     sonos = getComponentDeps "frontend";
     swiss_public_transport = getComponentDeps "cookidoo";
-    switch = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    switch_as_x = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    synology_dsm = getComponentDeps "camera";
     system_log = [
       isal
     ];
-    tasmota = getComponentDeps "camera";
-    todo = getComponentDeps "conversation";
-    traccar = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
-    trafikverket_camera = getComponentDeps "camera";
-    tts = getComponentDeps "conversation";
-    tuya = getComponentDeps "camera";
-    twilio = getComponentDeps "assist_pipeline" ++ getComponentDeps "camera";
     unifi_discovery = getComponentDeps "unifiprotect";
-    unifiprotect = getComponentDeps "camera";
-    universal = getComponentDeps "camera" ++ getComponentDeps "conversation";
-    uvc = getComponentDeps "camera";
-    vivotek = getComponentDeps "camera";
-    voicerss = getComponentDeps "tts";
-    weather = getComponentDeps "conversation";
-    websocket_api = getComponentDeps "camera" ++ getComponentDeps "conversation";
     xiaomi_miio = [
       arrow
     ];
-    yandextts = getComponentDeps "tts";
     yolink = getComponentDeps "cloud";
     zeroconf = getComponentDeps "shelly";
     zha = getComponentDeps "deconz" ++ getComponentDeps "frontend";
-    zoneminder = getComponentDeps "camera";
     zwave_js = getComponentDeps "frontend";
   };
 
