From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.plant: 2026.6.0 -> 2026.7.2
Date: Wed, 05 Aug 2026 14:46:38 +0000
Message-ID: <549555.patch.3aff0ff3d0b9@nixpkgs.nixlore.dev>
In-Reply-To: <549555@nixpkgs.nixlore.dev>
References: <549555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549555/commits/3aff0ff3d0b9a2de47c2fad9a3abca2b16426332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olen/homeassistant-plant/compare/v2026.6.0...v2026.7.2

Changelog: https://github.com/Olen/homeassistant-plant/releases/tag/v2026.7.2
---
 .../home-assistant/custom-components/plant/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index ab163a49bb96..cb66863230e0 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "plant";
-  version = "2026.6.0";
+  version = "2026.7.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-plant";
     tag = "v${version}";
-    hash = "sha256-WdUL4ne/sewIbdXpCbrpFMglIQA3qdvwSVuaww4lQYM=";
+    hash = "sha256-aWwwbXcHE5JS++QRyNgxmdEJSx5okvcBvt1+5IjGGl0=";
   };
 
   dependencies = [
@@ -30,6 +30,12 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # pytest_homeassistant_custom_component wants to write into its nix store path
+    "tests/test_conditions.py"
+    "tests/test_triggers.py"
+  ];
+
   meta = {
     description = "Alternative Plant component of home assistant";
     homepage = "https://github.com/Olen/homeassistant-plant";
