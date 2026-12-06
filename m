From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mypyllant: 0.9.19 -> 0.9.21
Date: Sun, 06 Dec 2026 20:06:06 +0000
Message-ID: <598434.patch.656434f33f62@nixpkgs.nixlore.dev>
In-Reply-To: <598434@nixpkgs.nixlore.dev>
References: <598434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598434/commits/656434f33f6222570773ab5c368974a7ae0d7d74
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/mypyllant/package.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index ea2c69a8f5b6..2c78659cf58b 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -1,6 +1,7 @@
 {
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  home-assistant,
   lib,
 
   # dependencies
@@ -11,7 +12,7 @@
   aioresponses,
   polyfactory,
   pytest-cov-stub,
-  pytest-homeassistant-custom-component,
+  pytest-homeassistant,
   pytest-xdist,
   pytestCheckHook,
 }:
@@ -19,13 +20,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "signalkraft";
   domain = "mypyllant";
-  version = "0.9.19";
+  version = "0.9.21";
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "mypyllant-component";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7+KHmsgfGPIIWu+TTumswcaEoyQF9KvBVAKNGtNhZuQ=";
+    hash = "sha256-GLNO1ParujXuLfRBaLnPUUFiU2DFSuw8pdW7KomULvg=";
   };
 
   dependencies = [
@@ -35,9 +36,10 @@ buildHomeAssistantComponent (finalAttrs: {
 
   nativeCheckInputs = [
     aioresponses
+    home-assistant
     polyfactory
     pytest-cov-stub
-    pytest-homeassistant-custom-component
+    pytest-homeassistant
     pytest-xdist
     pytestCheckHook
   ];
