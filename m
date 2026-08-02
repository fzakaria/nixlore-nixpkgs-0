From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hass-client: use finalAttrs
Date: Sun, 02 Aug 2026 03:18:37 +0000
Message-ID: <548305.patch.edea4dd46c6b@nixpkgs.nixlore.dev>
In-Reply-To: <548305@nixpkgs.nixlore.dev>
References: <548305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548305/commits/edea4dd46c6bd60c6cd880c9285914dfc247dc4a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-client/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hass-client/default.nix b/pkgs/development/python-modules/hass-client/default.nix
index 9d004223fd5d..5b8ebf454ffa 100644
--- a/pkgs/development/python-modules/hass-client/default.nix
+++ b/pkgs/development/python-modules/hass-client/default.nix
@@ -14,7 +14,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hass-client";
   version = "1.3.0";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "python-hass-client";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-mrS3kuG/6ZE02B0Ua10AAAsgVBrEDRJxNfmIHT+EHWw=";
   };
 
@@ -58,10 +58,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/music-assistant/python-hass-client/releases/tag/${version}";
+    changelog = "https://github.com/music-assistant/python-hass-client/releases/tag/${finalAttrs.version}";
     description = "Basic client for connecting to Home Assistant over websockets and REST";
     homepage = "https://github.com/music-assistant/python-hass-client";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
