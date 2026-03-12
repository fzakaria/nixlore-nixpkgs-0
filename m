From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] home-assistant-custom-lovelace-modules.schedular: remove with lib
Date: Thu, 12 Mar 2026 13:20:35 +0000
Message-ID: <499258.patch.550841fad7fe@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/550841fad7fe9b29b7af9f672388416572db5ee5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/scheduler/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
index 4994b5586f8e..011a8bb99885 100644
--- a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
@@ -21,11 +21,11 @@ buildHomeAssistantComponent rec {
   # has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Custom component for HA that enables the creation of scheduler entities";
     homepage = "https://github.com/nielsfaber/scheduler-component";
     changelog = "https://github.com/nielsfaber/scheduler-component/releases/tag/v${version}";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Plus;
   };
 }
