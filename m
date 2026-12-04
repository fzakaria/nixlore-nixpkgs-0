From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auth_oidc: 1.2.1 -> 1.4.0
Date: Fri, 04 Dec 2026 23:42:32 +0000
Message-ID: <597720.patch.01aa38008502@nixpkgs.nixlore.dev>
In-Reply-To: <597720@nixpkgs.nixlore.dev>
References: <597720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597720/commits/01aa380085021bc57c66b7b4f6bdda5a74f038e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/christiaangoossens/hass-oidc-auth/compare/v1.2.1...v1.4.0

Changelog: https://github.com/christiaangoossens/hass-oidc-auth/releases/tag/v1.4.0
---
 .../custom-components/auth_oidc/package.nix    | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
index 279596dbc29f..6f56413a8804 100644
--- a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -11,37 +11,32 @@
   pytestCheckHook,
   pytest-homeassistant-custom-component,
   pytest-cov-stub,
+  pytest-freezer,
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
     # Tests import directly from auth_oidc, but the component is installed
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
@@ -63,6 +58,7 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
     pytest-homeassistant-custom-component
     pytest-cov-stub
+    pytest-freezer
   ];
 
   meta = {
