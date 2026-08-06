From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] home-assistant-custom-components.yandex-station: enable tests that now work
Date: Thu, 06 Aug 2026 14:54:02 +0000
Message-ID: <549900.patch.a10ec952d8c4@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/a10ec952d8c4dadb0e2c9bdccf299e8c1c228ffe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/yandex-station/package.nix         | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index f59180a2050c..ae6cbed77410 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -23,15 +23,6 @@ buildHomeAssistantComponent rec {
     zeroconf
   ];
 
-  disabledTests = [
-    # 'µg/m³' vs 'μg/m³'
-    "test_sensor_qingping"
-  ];
-
-  disabledTestPaths = [
-    # this test seems to be broken
-    "tests/test_local.py::test_track"
-  ];
   nativeCheckInputs = [
     home-assistant
     pytestCheckHook
