From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] home-assistant-custom-components.powercalc: 1.27.0 -> 1.27.1
Date: Tue, 08 Dec 2026 00:27:11 +0000
Message-ID: <599026.patch.94ff1a398352@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/94ff1a398352d8d26757f3e917e4388cb4393acb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/powercalc/package.nix   | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index 3fa65a3d202b..ce84637e7a9a 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  fetchpatch,
 
   # dependencies
   numpy,
@@ -10,36 +11,49 @@
   aioresponses,
   gitMinimal,
   gitpython,
+  home-assistant,
   jsonschema,
   pytest-freezegun,
-  pytest-homeassistant-custom-component,
+  pytest-homeassistant,
   pytestCheckHook,
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
   owner = "bramstroker";
   domain = "powercalc";
-  version = "1.27.0";
+  version = "1.27.1";
 
   src = fetchFromGitHub {
     owner = "bramstroker";
     repo = "homeassistant-powercalc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cutPSIXOPrA1PkFbgRxZWoiQxpS/nbaJvKdBKJJ+Ne0=";
+    hash = "sha256-IuAZ4EdoKYaUcNlLvkGN09e7LvGrXJTKD7tO1hZT0CI=";
   };
 
+  patches = [
+    # Resolve area names to IDs for HASSS 2026.12
+    (fetchpatch {
+      url = "https://github.com/bramstroker/homeassistant-powercalc/commit/f9f906856a53608891a1b06b81ffbc307665e8fb.patch";
+      hash = "sha256-BAnFuvWC9is7tXPY8V+/qw5flc+EYbkyD6NOo6tlJQI=";
+    })
+  ];
+
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
     aioresponses
     gitMinimal
     gitpython
+    home-assistant
     jsonschema
     pytest-freezegun
-    pytest-homeassistant-custom-component
+    pytest-homeassistant
     pytestCheckHook
   ];
 
+  # Tests share one configuration directory and are not parallel safe
+  dontUsePytestXdist = true;
+
   preCheck = ''
     patchShebangs --build tests/setup.sh
     tests/setup.sh
