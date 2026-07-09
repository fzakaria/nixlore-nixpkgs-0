From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant-custom-components.homematicip_local: 2.7.3 -> 2.8.2
Date: Thu, 09 Jul 2026 02:18:29 +0000
Message-ID: <539795.patch.fac1620b96dd@nixpkgs.nixlore.dev>
In-Reply-To: <539795@nixpkgs.nixlore.dev>
References: <539795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539795/commits/fac1620b96dd5dd9d05bbd2c80d4189d25660c20
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.7.3...2.8.2

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.8.2/changelog.md
---
 .../custom-components/homematicip_local/package.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 73ca78499249..f5a05af9eab6 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -8,6 +8,7 @@
   aiohomematic-test-support,
   home-assistant,
   openccu-data,
+  openccu-loom-client,
   pytest-homeassistant-custom-component,
   pytest-xdist,
   pytestCheckHook,
@@ -16,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.7.3";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-9dXvIxMMdHTOi9JbRsHbySqRUYq6dN+MzrOocq9cpdA=";
+    hash = "sha256-KCvchOYhBYJNYbc/7HvuwrXMDoxkl15ikpJPZMC4cEc=";
   };
 
   postPatch = ''
@@ -36,6 +37,7 @@ buildHomeAssistantComponent rec {
     aiohomematic
     aiohomematic-config
     openccu-data
+    openccu-loom-client
   ];
 
   nativeCheckInputs = [
@@ -54,8 +56,6 @@ buildHomeAssistantComponent rec {
   disabledTests = [
     # custom_components.homematicip_local.support.InvalidConfig: C
     "test_async_validate_config_and_get_system_information"
-    # Failed: Lingering timer after test <TimerHandle when=3043632.864116499 Store._async_schedule_callback_delayed_write() created at /nix/store/5rh57mhaihd9wff1rqnskvs8nxh9sv3z-homeassistant-2026.6.0/lib/python3.14/site-packages/homeassistant/helpers/storage.py:516>
-    "test_reauth_flow_success"
   ];
 
   meta = {
