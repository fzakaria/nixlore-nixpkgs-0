From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] home-assistant-custom-components.blueprints-updater: 2.14.6 -> 2.15.0
Date: Sun, 27 Sep 2026 16:36:34 +0000
Message-ID: <567554.patch.86d0b0f97c27@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/86d0b0f97c27746fb93f884d9b57eda0bf3c123a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luuquangvu/blueprints-updater/releases/tag/2.15.0
---
 .../custom-components/blueprints-updater/package.nix     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index b162a0733285..f346d1d93954 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.14.6";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-udj68ZlkSR2oldFfCEJh5A1gHF8GWb/iNluDrZ8L6us=";
+    hash = "sha256-ZfPfMrnUSaIEstkoocweit+wpk+/r+/L04uVGwZmKYc=";
   };
 
   patches = [
@@ -46,6 +46,11 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # validate_compatibility.py: error: Invalid --verify-pair-python: Python executable not found at .venv/bin/python
+    "test_compatibility_main_configures_global_uv_before_verification"
+  ];
+
   meta = {
     description = "Automatically update Home Assistant blueprints via native update entities";
     homepage = "https://github.com/luuquangvu/blueprints-updater/";
