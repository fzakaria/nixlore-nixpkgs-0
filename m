From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] home-assistant-custom-components.blueprints-updater: enable tests that now work
Date: Thu, 06 Aug 2026 14:53:59 +0000
Message-ID: <549900.patch.4647117adb3d@nixpkgs.nixlore.dev>
In-Reply-To: <549900@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900/commits/4647117adb3d2e7e3aaa455ac462373af9fb7e5b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/blueprints-updater/package.nix       | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index 838e567486aa..0d1f35a040bb 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -46,13 +46,6 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # pytest-homeassistant-custom-component tries to create temporary directories inside the nix store
-    "tests/integration/test_init.py::test_full_update_lifecycle"
-    "tests/integration/test_services.py::test_restore_blueprint_service"
-    "tests/integration/test_services.py::test_update_all_service"
-  ];
-
   meta = {
     description = "Automatically update Home Assistant blueprints via native update entities";
     homepage = "https://github.com/luuquangvu/blueprints-updater/";
