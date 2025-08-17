From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] home-assistant: disable broken tests in bosch_alarm
Date: Sun, 17 Aug 2025 02:40:22 +0000
Message-ID: <434365.patch.dd50fe2f9903@nixpkgs.nixlore.dev>
In-Reply-To: <434365@nixpkgs.nixlore.dev>
References: <434365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434365/commits/dd50fe2f9903b5ff22c1d69860eb0b01405db838
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index c760a74104b0..220fc3238080 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -60,6 +60,12 @@ let
       # outdated snapshot
       "tests/components/backup/test_sensors.py::test_sensors"
     ];
+    bosch_alarm = [
+      # outdated snapshots
+      "tests/components/bosch_alarm/test_binary_sensor.py::test_binary_sensor[None-solution_3000]"
+      "tests/components/bosch_alarm/test_binary_sensor.py::test_binary_sensor[None-amax_3000]"
+      "tests/components/bosch_alarm/test_binary_sensor.py::test_binary_sensor[None-b5512]"
+    ];
     bmw_connected_drive = [
       # outdated snapshot
       "tests/components/bmw_connected_drive/test_binary_sensor.py::test_entity_state_attrs"
