From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.govee-lan: drop
Date: Thu, 19 Feb 2026 05:08:18 +0000
Message-ID: <491977.patch.c8ad402f755a@nixpkgs.nixlore.dev>
In-Reply-To: <491977@nixpkgs.nixlore.dev>
References: <491977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491977/commits/c8ad402f755ac9b9f3740baacdc180eea95d3b90
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends to switch to govee2mqtt
---
 .../custom-components/govee-lan/package.nix   | 50 -------------------
 1 file changed, 50 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/govee-lan/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
deleted file mode 100644
index 723e1083df87..000000000000
--- a/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  fetchpatch2,
-  govee-led-wez,
-  pytest-cov-stub,
-  pytest-homeassistant-custom-component,
-  pytestCheckHook,
-}:
-
-buildHomeAssistantComponent {
-  owner = "wez";
-  domain = "govee_lan";
-  version = "unstable-2023-06-10";
-
-  src = fetchFromGitHub {
-    owner = "wez";
-    repo = "govee-lan-hass";
-    rev = "18d8455510d158496f7e5d4f0286f58bd61042bb";
-    hash = "sha256-ZhrxEPBEi+Z+2ZOAQ1amhO0tqvhM6tyFQgoRIVNDtXY=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/wez/govee-lan-hass/commit/b4cecac5ae00d95c49fcfe3bbfc405cbfc5dd84c.patch";
-      hash = "sha256-+MPO4kxxE1nZ/+sIY7v8WukHMrVowgMMBVfRDw2uv8o=";
-    })
-  ];
-
-  dependencies = [
-    govee-led-wez
-  ];
-
-  # AttributeError: 'async_generator' object has no attribute 'config'
-  doCheck = false;
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytest-homeassistant-custom-component
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Control Govee lights via the LAN API from Home Assistant";
-    homepage = "https://github.com/wez/govee-lan-hass";
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    license = lib.licenses.mit;
-  };
-}
