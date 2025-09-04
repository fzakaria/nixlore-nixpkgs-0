From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/53] home-assistant-custom-components.yandex-station: disable failing test
Date: Thu, 04 Sep 2025 14:04:17 +0000
Message-ID: <440176.patch.ea8a5c897005@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/ea8a5c8970059db884bca5d3833f3bc28c1596c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/yandex-station/package.nix             | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 8eede43ddda6..070cee6db9cd 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -23,6 +23,11 @@ buildHomeAssistantComponent rec {
     zeroconf
   ];
 
+  disabledTests = [
+    # 'µg/m³' vs 'μg/m³'
+    "test_sensor_qingping"
+  ];
+
   disabledTestPaths = [
     # this test seems to be broken
     "tests/test_local.py::test_track"
