From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.spook: run tests
Date: Wed, 28 Oct 2026 01:00:22 +0000
Message-ID: <579875.patch.9f00f5d87873@nixpkgs.nixlore.dev>
In-Reply-To: <579875@nixpkgs.nixlore.dev>
References: <579875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579875/commits/9f00f5d87873be1ef97e57b52fb8c034e0657cc4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/spook/package.nix       | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
index 9a660c629864..7d78e7b19c6b 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -3,6 +3,10 @@
   buildHomeAssistantComponent,
   cronsim,
   fetchFromGitHub,
+  pytest-cov-stub,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
 }:
 buildHomeAssistantComponent rec {
   owner = "frenck";
@@ -27,6 +31,23 @@ buildHomeAssistantComponent rec {
     cronsim
   ];
 
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # The sub-integration symlink hack is patched out by us
+    "test_remove_entry_unlinks_sub_integrations"
+    "test_setup_entry_loads_freshly_linked_sub_integration"
+    "test_setup_entry_restarts_for_helpers_left_without_their_link"
+
+    # snapshot is outdated
+    "test_automation_case[conversation-trigger-slots-and-response-template]"
+  ];
+
   meta = {
     changelog = "https://github.com/frenck/spook/releases/tag/v${version}";
     description = "Toolbox for Home Assistant";
