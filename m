From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pirate-weather: 1.9.2 -> 1.9.3
Date: Sun, 18 Oct 2026 03:11:21 +0000
Message-ID: <575475.patch.9ec96456b8c6@nixpkgs.nixlore.dev>
In-Reply-To: <575475@nixpkgs.nixlore.dev>
References: <575475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575475/commits/9ec96456b8c6e062ecd95b8735352321093102e7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/pirate-weather/package.nix           | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
index bb5db4ee0ea9..3f93ad0dd10d 100644
--- a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -3,7 +3,6 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   nix-update-script,
-  # Test dependencies
   pytestCheckHook,
   pytest-homeassistant-custom-component,
   pytest-asyncio,
@@ -12,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "Pirate-Weather";
   domain = "pirateweather";
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "pirate-weather-ha";
     tag = "v${version}";
-    hash = "sha256-mtvIwcngkbmaRLGTr3iaDY62SboSUQpYUTobHhT8S58=";
+    hash = "sha256-HFFFpLVzVk22/AKpliBP1rTRvcPW6F8+TAK8TIF/QWw=";
   };
 
   nativeCheckInputs = [
@@ -35,7 +34,5 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/Pirate-Weather/pirate-weather-ha";
     maintainers = with lib.maintainers; [ CodedNil ];
     license = lib.licenses.asl20;
-    # https://github.com/Pirate-Weather/pirate-weather-ha/issues/642
-    broken = true;
   };
 }
