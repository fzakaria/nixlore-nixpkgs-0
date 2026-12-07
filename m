From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auth_oidc: 1.2.1 -> 1.4.0
Date: Mon, 07 Dec 2026 04:44:46 +0000
Message-ID: <598600.patch.4d139d1cde71@nixpkgs.nixlore.dev>
In-Reply-To: <598600@nixpkgs.nixlore.dev>
References: <598600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598600/commits/4d139d1cde71ce669ea4a974fcf145d4368ae697
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/christiaangoossens/hass-oidc-auth/releases/tag/v1.4.0
Diff: https://github.com/christiaangoossens/hass-oidc-auth/compare/v1.2.1...v1.4.0
Test-migration: https://github.com/christiaangoossens/hass-oidc-auth/pull/452
Jinja2-dependency: https://github.com/christiaangoossens/hass-oidc-auth/pull/433
Assisted-by: Pi (OpenAI gpt-6.2-sol)
(cherry picked from commit d8aaf3bd128492f019ee9bf78b650981b29b7bb6)
---
 .../custom-components/auth_oidc/package.nix   | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
index 279596dbc29f..349f224bd44e 100644
--- a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -4,44 +4,38 @@
   fetchFromGitHub,
   fetchNpmDeps,
   aiofiles,
-  jinja2,
+  home-assistant,
   joserfc,
   nodejs,
   npmHooks,
   pytestCheckHook,
-  pytest-homeassistant-custom-component,
+  pytest-homeassistant,
   pytest-cov-stub,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "christaangoossens";
   domain = "auth_oidc";
-  version = "1.2.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "christiaangoossens";
     repo = "hass-oidc-auth";
     tag = "v${version}";
-    hash = "sha256-vwQDrMM4phbrXT85Syyz6hWEIhLB3TKNNTM04OdvNWk=";
+    hash = "sha256-4Rr4v9vju8AEXqEB/J3O0hdcPqsHMhIOMUp0g6BHhE8=";
   };
 
   postPatch = ''
-    # Tests import directly from auth_oidc, but the component is installed
+    # This test imports directly from auth_oidc, but the component is installed
     # under custom_components.auth_oidc
-    for f in tests/test_hass_webserver.py tests/test_state_store.py; do
-      substituteInPlace "$f" \
-        --replace-fail "from auth_oidc" "from custom_components.auth_oidc"
-    done
-
-    # Home Assistant 2026.11 stores person data in PersonData dataclass instead of tuple
-    substituteInPlace tests/test_hass_auth_provider.py \
-      --replace-fail "hass.data[PERSON_DOMAIN][1]" "hass.data[PERSON_DOMAIN].storage_collection"
+    substituteInPlace tests/test_hass_webserver.py \
+      --replace-fail "from auth_oidc" "from custom_components.auth_oidc"
   '';
 
   env.npmDeps = fetchNpmDeps {
     name = "${domain}-npm-deps";
     inherit src;
-    hash = "sha256-yAm08NVz2Ln6ob9LoPfxuz6U1oBS4AEydIQHhv0WpOg=";
+    hash = "sha256-1vRDQo72Ecd5Il/slNr/IsejUqcW3Qd8AYCduEsRfzU=";
   };
 
   nativeBuildInputs = [
@@ -51,7 +45,6 @@ buildHomeAssistantComponent rec {
 
   dependencies = [
     aiofiles
-    jinja2
     joserfc
   ];
 
@@ -60,9 +53,10 @@ buildHomeAssistantComponent rec {
   '';
 
   nativeCheckInputs = [
+    home-assistant
     pytestCheckHook
-    pytest-homeassistant-custom-component
     pytest-cov-stub
+    pytest-homeassistant
   ];
 
   meta = {
