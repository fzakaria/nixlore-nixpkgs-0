From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.powercalc: 1.26.0 -> 1.26.1
Date: Tue, 20 Oct 2026 14:07:04 +0000
Message-ID: <576420.patch.eaec6d2b045a@nixpkgs.nixlore.dev>
In-Reply-To: <576420@nixpkgs.nixlore.dev>
References: <576420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576420/commits/eaec6d2b045a364d578e9c95dbfc2075cfda90be
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/powercalc/package.nix   | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index 563063c4fcfd..1153b8a7262e 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -8,37 +8,37 @@
 
   # tests
   aioresponses,
+  gitMinimal,
   gitpython,
-  home-assistant,
   jsonschema,
   pytest-freezegun,
   pytest-homeassistant-custom-component,
   pytestCheckHook,
 }:
 
-buildHomeAssistantComponent rec {
+buildHomeAssistantComponent (finalAttrs: {
   owner = "bramstroker";
   domain = "powercalc";
-  version = "1.26.0";
+  version = "1.26.1";
 
   src = fetchFromGitHub {
-    inherit owner;
+    owner = "bramstroker";
     repo = "homeassistant-powercalc";
-    tag = "v${version}";
-    hash = "sha256-XUHQYHZ4PMkxobENb3xo2W7MGju/vN+iJfI6NVaP+RM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oeOQ4h+sCSqHn+li9R5q26LGE+FOFzoD4iKQ+ZGIKjw=";
   };
 
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
     aioresponses
+    gitMinimal
     gitpython
     jsonschema
     pytest-freezegun
     pytest-homeassistant-custom-component
     pytestCheckHook
-  ]
-  ++ home-assistant.getPackages "camera" home-assistant.python3Packages;
+  ];
 
   preCheck = ''
     patchShebangs --build tests/setup.sh
@@ -46,10 +46,10 @@ buildHomeAssistantComponent rec {
   '';
 
   meta = {
-    changelog = "https://github.com/bramstroker/homeassistant-powercalc/releases/tag/${src.tag}";
+    changelog = "https://github.com/bramstroker/homeassistant-powercalc/releases/tag/${finalAttrs.src.tag}";
     description = "Custom Home Assistant component for virtual power sensors";
     homepage = "https://github.com/bramstroker/homeassistant-powercalc";
     maintainers = with lib.maintainers; [ CodedNil ];
     license = lib.licenses.mit;
   };
-}
+})
