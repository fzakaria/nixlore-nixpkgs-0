From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.flightradar24: 2.4.2 -> 2.5.0
Date: Sat, 14 Nov 2026 01:25:50 +0000
Message-ID: <587927.patch.4a31dfb0a426@nixpkgs.nixlore.dev>
In-Reply-To: <587927@nixpkgs.nixlore.dev>
References: <587927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587927/commits/4a31dfb0a4261217748ad5d9493fd5244e170da4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandrErohin/home-assistant-flightradar24/compare/v2.4.2...v2.5.0

Changelog: https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/v2.5.0
---
 .../custom-components/flightradar24/package.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 7255486f7f19..47e9b5614bc5 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -3,21 +3,22 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   flightradarapi,
+  home-assistant,
   pycountry,
-  pytest-homeassistant-custom-component,
+  pytest-homeassistant,
   pytestCheckHook,
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.4.2";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r/SPeTv9W1PZY6qC3iAEKxvzsNneAQMvjwiGHR4NXOE=";
+    hash = "sha256-5FJngWHghZW8xvL6ZkkEJDqHVLHGgHUG/gappayuEsE=";
   };
 
   ignoreVersionRequirement = [
@@ -31,7 +32,8 @@ buildHomeAssistantComponent (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    pytest-homeassistant-custom-component
+    home-assistant
+    pytest-homeassistant
     pytestCheckHook
   ];
 
