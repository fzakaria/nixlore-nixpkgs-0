From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.moonraker: 1.14.0b0 -> 1.14.0
Date: Mon, 16 Nov 2026 00:56:27 +0000
Message-ID: <588832.patch.8d2a76bf76d9@nixpkgs.nixlore.dev>
In-Reply-To: <588832@nixpkgs.nixlore.dev>
References: <588832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588832/commits/8d2a76bf76d96d3e702c90c697030f5f8fd8fb36
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/1.14.0
---
 .../custom-components/moonraker/package.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index a426e2482262..4e46f9c18f32 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -5,7 +5,8 @@
   home-assistant,
   pytestCheckHook,
   pytest-cov-stub,
-  pytest-homeassistant-custom-component,
+  pytest-homeassistant,
+  homeassistant,
 
   # dependency
   moonraker-api,
@@ -14,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "marcolivierarsenault";
   domain = "moonraker";
-  version = "1.14.0b0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "marcolivierarsenault";
     repo = "moonraker-home-assistant";
     tag = finalAttrs.version;
-    hash = "sha256-+UlrhAi5QGqXgxfxCTzvVgkuhyDbh1e5ltYbPhXGkN8=";
+    hash = "sha256-6UvTQx5pjq/99I0ptw4chQlMqQZwo0xpD2Mc0L077eI=";
   };
 
   dependencies = [
@@ -28,7 +29,8 @@ buildHomeAssistantComponent (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    pytest-homeassistant-custom-component
+    homeassistant
+    pytest-homeassistant
     pytest-cov-stub
     pytestCheckHook
   ]
