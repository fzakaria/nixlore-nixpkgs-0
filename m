From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "home-assistant.python.pkgs.hass-web-proxy-lib: disable tests"
Date: Fri, 05 Dec 2025 13:33:27 +0000
Message-ID: <468103.patch.2db576e2a233@nixpkgs.nixlore.dev>
In-Reply-To: <468103@nixpkgs.nixlore.dev>
References: <468103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468103/commits/2db576e2a23325b3fda5103c5aac784ab0cd9638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 83dc748f46d400179a8f249792e1cf961448a418.

The test failures were caused by pytest-homeassistant-custom-component
which has since been fixed.
---
 .../python-modules/hass-web-proxy-lib/default.nix              | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
index ac98dc6bd7a2..9298bb0e9476 100644
--- a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
@@ -52,8 +52,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-homeassistant-custom-component
     pytest-timeout
-    # https://github.com/dermotduffy/hass-web-proxy-lib/issues/110
-    # pytestCheckHook
+    pytestCheckHook
   ];
 
   disabledTests = [
