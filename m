From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] home-assistant-custom-components.powercalc: 1.20.14 -> 1.21.0
Date: Fri, 19 Jun 2026 21:43:35 +0000
Message-ID: <533440.patch.75e63d8f15f9@nixpkgs.nixlore.dev>
In-Reply-To: <533440@nixpkgs.nixlore.dev>
References: <533440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533440/commits/75e63d8f15f97596780676f9c5c0b2eec6e43246
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bramstroker/homeassistant-powercalc/compare/v1.20.14...v1.21.0

Changelog: https://github.com/bramstroker/homeassistant-powercalc/releases/tag/v1.21.0
---
 .../custom-components/powercalc/package.nix         | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index 4a13ef623d24..eadef67ec1b0 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  fetchpatch,
 
   # dependencies
   numpy,
@@ -18,23 +17,15 @@
 buildHomeAssistantComponent rec {
   owner = "bramstroker";
   domain = "powercalc";
-  version = "1.20.14";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-powercalc";
     tag = "v${version}";
-    hash = "sha256-Tm9h6ZHByuiM9XZz3D1TZR3ISbb16l0K1Vy8sJxI4+s=";
+    hash = "sha256-XVLemGYPuArcwek6zEZW/MS79sUWL2qbeUSTNarsZ8I=";
   };
 
-  patches = [
-    # Fix compatibility with Home-Assistant 2026.5.0
-    (fetchpatch {
-      url = "https://github.com/bramstroker/homeassistant-powercalc/commit/3d5e162954c21adfd9251c4d8e21872e66680454.patch";
-      hash = "sha256-7InjKxT8gPiR2IvLbA4oZpkgPRJbQY39SF4YNPilp4k=";
-    })
-  ];
-
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
