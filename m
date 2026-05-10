From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/69] home-assistant.tests.components.hypontech: re-enable test_sensors
Date: Sun, 10 May 2026 23:09:58 +0000
Message-ID: <518877.patch.3c7fc7688aee@nixpkgs.nixlore.dev>
In-Reply-To: <518877@nixpkgs.nixlore.dev>
References: <518877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518877/commits/3c7fc7688aeeaeeef6242db505282cde2be71e68
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed upstream in home-assistant/core#167273.
---
 pkgs/servers/home-assistant/tests.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 42de467a80ac..60bc86ca144c 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -94,10 +94,6 @@ let
   };
 
   extraDisabledTestPaths = {
-    hypontech = [
-      # outdated snapshot
-      "tests/components/hypontech/test_sensor.py::test_sensors"
-    ];
     influxdb = [
       # These tests fail because they check for the number of warnings in the
       # logs and there is an extra warning in the logs:
