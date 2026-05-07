From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant-custom-components.homematicip_local: 2.6.0 -> 2.7.3
Date: Thu, 07 May 2026 00:19:16 +0000
Message-ID: <517482.patch.521752b06879@nixpkgs.nixlore.dev>
In-Reply-To: <517482@nixpkgs.nixlore.dev>
References: <517482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517482/commits/521752b06879fb9748edb0c3f08b529c49ddc2f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.6.0...2.7.3

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.7.3/changelog.md
---
 .../homematicip_local/package.nix                 | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 60dc275ef585..2c26d535c936 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -7,20 +7,22 @@
   aiohomematic-config,
   aiohomematic-test-support,
   home-assistant,
+  openccu-data,
   pytest-homeassistant-custom-component,
+  pytest-xdist,
   pytestCheckHook,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.6.0";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-u3REMGuaQ+wQgDgiTvplBRMbzZJDUfcbyJm9tYOuYIw=";
+    hash = "sha256-9dXvIxMMdHTOi9JbRsHbySqRUYq6dN+MzrOocq9cpdA=";
   };
 
   postPatch = ''
@@ -33,20 +35,25 @@ buildHomeAssistantComponent rec {
   dependencies = [
     aiohomematic
     aiohomematic-config
+    openccu-data
   ];
 
   nativeCheckInputs = [
     aiohomematic-test-support
     async-upnp-client
     pytest-homeassistant-custom-component
+    pytest-xdist
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # tries to write to the Nix store
+    "tests/test_blueprints.py"
+  ];
+
   disabledTests = [
     # custom_components.homematicip_local.support.InvalidConfig: C
     "test_async_validate_config_and_get_system_information"
-    # Failed: Lingering timer after test <TimerHandle when=3043632.864116499 Store._async_schedule_callback_delayed_write() created at /nix/store/5rh57mhaihd9wff1rqnskvs8nxh9sv3z-homeassistant-2026.6.0/lib/python3.14/site-packages/homeassistant/helpers/storage.py:516>
-    "test_reauth_flow_success"
   ];
 
   meta = {
