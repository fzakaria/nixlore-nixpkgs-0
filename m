From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.homewhiz: 0.5.27 -> 0.5.30
Date: Thu, 03 Dec 2026 11:06:32 +0000
Message-ID: <597030.patch.7439bf5e31d8@nixpkgs.nixlore.dev>
In-Reply-To: <597030@nixpkgs.nixlore.dev>
References: <597030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597030/commits/7439bf5e31d89119809c472acf8621b363e0f39e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/homewhiz/package.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
index f1b3a0f30366..0d273964ff50 100644
--- a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
@@ -3,7 +3,6 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
 
-  aiohttp,
   awsiotsdk,
   bleak,
   bleak-retry-connector,
@@ -14,17 +13,21 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "home-assistant-HomeWhiz";
   domain = "homewhiz";
-  version = "0.5.27";
+  version = "0.5.30";
 
   src = fetchFromGitHub {
     owner = "home-assistant-HomeWhiz";
     repo = "home-assistant-HomeWhiz";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-r8+1y6QruTdRr0XLy2jqD46VomvnkLwFoXp69d+lyzk=";
+    tag = finalAttrs.version;
+    hash = "sha256-lsaTJ/csxyEa09xwtKn9VepgTkvcnuxie0ZsnFtsdi4=";
   };
 
+  postPatch = ''
+    substituteInPlace custom_components/homewhiz/manifest.json \
+      --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
+  '';
+
   dependencies = [
-    aiohttp
     awsiotsdk
     bidict
     bleak
