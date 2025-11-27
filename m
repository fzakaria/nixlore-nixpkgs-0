From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] home-assistant.python.pkgs.hass-web-proxy-lib: disable tests
Date: Thu, 27 Nov 2025 00:22:14 +0000
Message-ID: <465435.patch.83dc748f46d4@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/83dc748f46d400179a8f249792e1cf961448a418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are incompatible with Home Assistant 2025.12.0.
---
 .../python-modules/hass-web-proxy-lib/default.nix              | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
index 9298bb0e9476..ac98dc6bd7a2 100644
--- a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
@@ -52,7 +52,8 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-homeassistant-custom-component
     pytest-timeout
-    pytestCheckHook
+    # https://github.com/dermotduffy/hass-web-proxy-lib/issues/110
+    # pytestCheckHook
   ];
 
   disabledTests = [
