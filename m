From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.calendar_export: 0.1.0-unstable-2025-12-13 -> 0.2.0
Date: Wed, 02 Sep 2026 11:32:41 +0000
Message-ID: <559109.patch.f37f622a2674@nixpkgs.nixlore.dev>
In-Reply-To: <559109@nixpkgs.nixlore.dev>
References: <559109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559109/commits/f37f622a2674377b6453dd95a653ffef28695aca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/josephabbey/ha_calendar_export/releases/tag/v0.2.0
---
 .../custom-components/calendar_export/package.nix     | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
index 7e090b453eea..8f2d6fe6ecbd 100644
--- a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
@@ -5,16 +5,16 @@
   icalendar,
 }:
 
-buildHomeAssistantComponent {
+buildHomeAssistantComponent (finalAttrs: {
   owner = "JosephAbbey";
   domain = "calendar_export";
-  version = "0.1.0-unstable-2025-12-13";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "JosephAbbey";
     repo = "ha_calendar_export";
-    rev = "abe73d46a42aaec11aca19fed7913ceb525ca784";
-    hash = "sha256-x1UXjpFXKU06FDPLbpPx39nwr1o3ZuluWuSNKomS8SU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7cz9G6/oVRTMA4UhEftC1NEvHhEjHwv1drIu6lkmCOs=";
   };
 
   dependencies = [ icalendar ];
@@ -22,9 +22,10 @@ buildHomeAssistantComponent {
   ignoreVersionRequirement = [ "icalendar" ];
 
   meta = {
+    changelog = "https://github.com/josephabbey/ha_calendar_export/releases/tag/${finalAttrs.src.tag}";
     description = "Export calendar events in the iCalendar format";
     homepage = "https://github.com/JosephAbbey/ha_calendar_export";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
