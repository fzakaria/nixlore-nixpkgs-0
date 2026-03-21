From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 6.14.0
Date: Sat, 21 Mar 2026 12:58:26 +0000
Message-ID: <501935.patch.ff1ed73e0be6@nixpkgs.nixlore.dev>
In-Reply-To: <501935@nixpkgs.nixlore.dev>
References: <501935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501935/commits/ff1ed73e0be60f68cb3c816ddec89a41184ffe04
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amitfin/oref_alert/compare/v4.1.1...v6.14.0

Changelog: https://github.com/amitfin/oref_alert/releases/tag/v
---
 .../custom-components/oref_alert/package.nix  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
index 909e5c4e1129..2f8c25590ee9 100644
--- a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
@@ -8,20 +8,28 @@
   pytestCheckHook,
   pytest-homeassistant-custom-component,
   pytest-freezer,
+  pytest-cov-stub,
+  home-assistant-frontend,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "amitfin";
   domain = "oref_alert";
-  version = "4.1.1";
+  version = "6.14.0";
 
   src = fetchFromGitHub {
     owner = "amitfin";
     repo = "oref_alert";
     tag = "v${version}";
-    hash = "sha256-nWp8cG0lFYUEO11lcZGkqx5QvOSfSVnqIqpHA8YAN30=";
+    hash = "sha256-g3Ae2AwdhcBv9v3aFjFAqxCPYVBFtQxsbtVAEOL2A60=";
   };
 
+  # Do not publish cards, currently broken, attempting to write to nix store.
+  postPatch = ''
+    substituteInPlace custom_components/oref_alert/__init__.py \
+      --replace-fail 'version = await publish_cards(hass)' 'version = "1.0.0"'
+  '';
+
   dependencies = [
     aiofiles
     shapely
@@ -30,10 +38,18 @@ buildHomeAssistantComponent rec {
 
   ignoreVersionRequirement = [ "shapely" ];
 
+  # These tests are broken with cards removed.
+  disabledTestPaths = [
+    "tests/test_custom_cards.py"
+    "tests/test_init.py"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-homeassistant-custom-component
     pytest-freezer
+    pytest-cov-stub
+    home-assistant-frontend
   ];
 
   meta = {
