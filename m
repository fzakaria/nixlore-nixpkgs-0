From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] home-assistant-custom-components.homewhiz: run pytest
Date: Wed, 09 Dec 2026 16:41:49 +0000
Message-ID: <599916.patch.833803018d0d@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/833803018d0d5e2db2adca5832399789a5bbe1c8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/homewhiz/package.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
index 0d273964ff50..6aee0c1ca4f6 100644
--- a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
@@ -2,12 +2,16 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  pytestCheckHook,
 
   awsiotsdk,
   bleak,
   bleak-retry-connector,
   bidict,
   dacite,
+  home-assistant,
+  aiousbwatcher,
+  serialx,
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
@@ -35,6 +39,13 @@ buildHomeAssistantComponent (finalAttrs: {
     dacite
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    home-assistant
+    aiousbwatcher
+    serialx
+  ];
+
   meta = {
     changelog = "https://github.com/home-assistant-HomeWhiz/home-assistant-HomeWhiz/releases/tag/${finalAttrs.src.tag}";
     description = "Home Assistant custom component for devices that can connect to HomeWhiz mobile app (Beko, Grundig, Arcelik)";
