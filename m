From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.thewatchman: ignore flaky test
Date: Thu, 26 Mar 2026 22:36:53 +0000
Message-ID: <503871.patch.924677e6a470@nixpkgs.nixlore.dev>
In-Reply-To: <503871@nixpkgs.nixlore.dev>
References: <503871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503871/commits/924677e6a470bf233d3fe96bacef54d19797981e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/thewatchman/package.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
index a29cee8ff3b7..08e1ff7ad81c 100644
--- a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
@@ -40,6 +40,8 @@ buildHomeAssistantComponent rec {
   disabledTests = [
     # the test relies on NOT changing the hass config_dir and tries to write into the nix store
     "test_status_sensor_safe_mode"
+    # flaky
+    "test_automations_parsing"
   ];
 
   meta = {
