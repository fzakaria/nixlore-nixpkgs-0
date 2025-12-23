From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] home-assistant-custom-components.mypyllant: fix tests
Date: Tue, 23 Dec 2025 12:33:17 +0000
Message-ID: <473565.patch.1c012617074c@nixpkgs.nixlore.dev>
In-Reply-To: <473565@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565/commits/1c012617074c5eac315d3cfc2a2c5d387a061a37
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ytest-homeassistant-custom-component.patch | 21 +++++++++++++++++++
 .../custom-components/mypyllant/package.nix   |  6 ++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mypyllant/migrate-to-new-pytest-homeassistant-custom-component.patch

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/migrate-to-new-pytest-homeassistant-custom-component.patch b/pkgs/servers/home-assistant/custom-components/mypyllant/migrate-to-new-pytest-homeassistant-custom-component.patch
new file mode 100644
index 000000000000..34bf35a26129
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/migrate-to-new-pytest-homeassistant-custom-component.patch
@@ -0,0 +1,21 @@
+diff --git a/tests/test_services.py b/tests/test_services.py
+index 1fb07b3..f7a552c 100644
+--- a/tests/test_services.py
++++ b/tests/test_services.py
+@@ -3,6 +3,7 @@ from dataclasses import asdict
+ 
+ import pytest
+ from homeassistant.helpers.entity_registry import DATA_REGISTRY, EntityRegistry
++from homeassistant.helpers.trigger import TRIGGERS, TRIGGER_PLATFORM_SUBSCRIPTIONS
+ from homeassistant.loader import (
+     DATA_COMPONENTS,
+     DATA_INTEGRATIONS,
+@@ -31,6 +32,8 @@ def setup_hass_for_service_test(hass):
+     hass.data[DATA_PRELOAD_PLATFORMS] = {}
+     hass.data[DATA_MISSING_PLATFORMS] = {}
+     hass.data[DATA_REGISTRY] = EntityRegistry(hass)
++    hass.data[TRIGGER_PLATFORM_SUBSCRIPTIONS] = []
++    hass.data[TRIGGERS] = {}
+     return hass
+ 
+ 
diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index e16c0fb998c8..4d2d6a607474 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -1,6 +1,7 @@
 {
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
 
   # dependencies
@@ -28,6 +29,11 @@ buildHomeAssistantComponent rec {
     hash = "sha256-6T8SGAP2535VqZmvSeITpMIa0SBJhnWsOKM1Y66WhHE=";
   };
 
+  patches = [
+    # Migrates tests to the new version of `pytest-homeassistant-custom-component` (see https://github.com/signalkraft/mypyllant-component/pull/394).
+    ./migrate-to-new-pytest-homeassistant-custom-component.patch
+  ];
+
   dependencies = [
     mypyllant
     voluptuous
