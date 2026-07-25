From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.thewatchman: disable timing sensitive test
Date: Sat, 25 Jul 2026 12:08:19 +0000
Message-ID: <545584.patch.6685ba359d19@nixpkgs.nixlore.dev>
In-Reply-To: <545584@nixpkgs.nixlore.dev>
References: <545584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545584/commits/6685ba359d19903f720a8f7e1d56fcc842389034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/thewatchman/package.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
index 80405cf4ba7e..11899f1cb21d 100644
--- a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
@@ -41,6 +41,8 @@ buildHomeAssistantComponent rec {
     "test_status_sensor_safe_mode"
     # flaky
     "test_automations_parsing"
+    # Timing sensitive: Should still not be called (T=2.5 < T=3)
+    "test_debounce_rescan"
   ];
 
   meta = {
