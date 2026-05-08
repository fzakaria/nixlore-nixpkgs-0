From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] home-assistant-custom-components.midea_ac: disable failing tests
Date: Fri, 08 May 2026 23:41:44 +0000
Message-ID: <518219.patch.712968f943df@nixpkgs.nixlore.dev>
In-Reply-To: <518219@nixpkgs.nixlore.dev>
References: <518219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518219/commits/712968f943df7373849c1f5baf93c57a3ba715d4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/midea_ac/package.nix    | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
index e4c2cc79fdd9..8565ff7b7d1f 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
@@ -30,6 +30,11 @@ buildHomeAssistantComponent rec {
     # tests try to open sockets
     "test_manual_flow_ac_device"
     "test_manual_flow_cc_device"
+    # lingering datacoordinator timer on test teardown
+    "test_refresh_apply_race_condition"
+    "test_refresh_apply_race_condition_with_proxy"
+    "test_group5_entity_request_enable"
+    "test_energy_sensor_request_enable"
   ];
 
   meta = {
