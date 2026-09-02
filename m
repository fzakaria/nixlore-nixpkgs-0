From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/93] home-assistant-custom-components.powercalc: 1.24.1 -> 1.25.3
Date: Wed, 02 Sep 2026 20:40:25 +0000
Message-ID: <559280.patch.481792160cc1@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/481792160cc1053009d391ecb0410b121ae4907c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bramstroker/homeassistant-powercalc/compare/v1.24.1...v1.25.3

Changelog: https://github.com/bramstroker/homeassistant-powercalc/releases/tag/v1.25.3
---
 .../custom-components/powercalc/package.nix    | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index a70060e32936..ac06e3a70bed 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -7,32 +7,36 @@
   numpy,
 
   # tests
+  aioresponses,
+  gitpython,
   home-assistant,
-  pytestCheckHook,
-  pytest-homeassistant-custom-component,
+  jsonschema,
   pytest-freezegun,
-  aioresponses,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "bramstroker";
   domain = "powercalc";
-  version = "1.24.1";
+  version = "1.25.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-powercalc";
     tag = "v${version}";
-    hash = "sha256-sxwaly6JH3oJumcBzvbNPWJZVEuoOejvkaxiGa5fcnk=";
+    hash = "sha256-Cwg0E0ppk7auAiOb++F56UqEc6cBbGi7fAdFJVn1wbI=";
   };
 
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
-    pytest-homeassistant-custom-component
-    pytestCheckHook
     aioresponses
+    gitpython
+    jsonschema
     pytest-freezegun
+    pytest-homeassistant-custom-component
+    pytestCheckHook
   ]
   ++ home-assistant.getPackages "camera" home-assistant.python3Packages;
 
