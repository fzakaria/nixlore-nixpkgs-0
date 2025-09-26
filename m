From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] home-assistant-custom-components.yandex-station: 3.20.0 -> 3.20.1
Date: Fri, 26 Sep 2025 09:32:17 +0000
Message-ID: <446288.patch.7872d9532ddc@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/7872d9532ddc9f1028665679e4b92531c1fb88a8
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yandex-station/package.nix                  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 231af74406f3..1b7dfe28a073 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -10,29 +10,36 @@
 buildHomeAssistantComponent rec {
   owner = "AlexxIT";
   domain = "yandex_station";
-  version = "3.19.1";
+  version = "3.20.1";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "YandexStation";
     tag = "v${version}";
-    hash = "sha256-O+LHD9wKnXaNX/aVrt5lOuuqi1ymF+YqEJP+24NVBhw=";
+    hash = "sha256-AP0GAJrGZq2z0HlsARfhVZiv7yaeOKg05GjV95ljVdU=";
   };
 
   dependencies = [
     zeroconf
   ];
 
-  pytestFlagsArray = [
+  disabledTests = [
+    # 'µg/m³' vs 'μg/m³'
+    "test_sensor_qingping"
+  ];
+
+  disabledTestPaths = [
     # this test seems to be broken
-    "--deselect=tests/test_local.py::test_track"
+    "tests/test_local.py::test_track"
   ];
   nativeCheckInputs = [
     home-assistant
     pytestCheckHook
-  ] ++ (home-assistant.getPackages "stream" home-assistant.python.pkgs);
+  ]
+  ++ (home-assistant.getPackages "stream" home-assistant.python.pkgs);
 
   meta = {
+    changelog = "https://github.com/AlexxIT/YandexStation/releases/tag/${src.tag}";
     description = "Controlling Yandex.Station and other smart home devices with Alice from Home Assistant";
     homepage = "https://github.com/AlexxIT/YandexStation";
     license = lib.licenses.mit;
