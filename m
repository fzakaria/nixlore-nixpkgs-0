From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] home-assistant.intents: 2025.9.3 -> 2025.10.1
Date: Wed, 01 Oct 2025 12:33:21 +0000
Message-ID: <447720.patch.88f522718d8b@nixpkgs.nixlore.dev>
In-Reply-To: <447720@nixpkgs.nixlore.dev>
References: <447720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447720/commits/88f522718d8b70483d750391d96f0cefe1343e88
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OHF-Voice/intents-package/compare/2025.9.3...2025.10.1

Changelog: https://github.com/OHF-Voice/intents-package/releases/tag/2025.9.24
           https://github.com/OHF-Voice/intents-package/releases/tag/2025.10.1
---
 pkgs/servers/home-assistant/intents.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
index be6457137a87..12be866ba2e5 100644
--- a/pkgs/servers/home-assistant/intents.nix
+++ b/pkgs/servers/home-assistant/intents.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -23,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "home-assistant-intents";
-  version = "2025.9.3";
+  version = "2025.10.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -33,7 +32,7 @@ buildPythonPackage rec {
     repo = "intents-package";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-Oy8q7Gi5vn/xPj1AGRU3/o45AHLCoBxgdQ5Zcs3AFTM=";
+    hash = "sha256-xYmPbiDDnznm9fl8rtnkMAswGAX+3iWwticqaOzF9Jk=";
   };
 
   build-system = [
@@ -63,11 +62,6 @@ buildPythonPackage rec {
     "intents/tests"
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isx86_64 [
-    # assert 100 == -100.0
-    "test_HassLightSet_name_brightness"
-  ];
-
   meta = with lib; {
     changelog = "https://github.com/OHF-Voice/intents-package/releases/tag/${src.tag}";
     description = "Intents to be used with Home Assistant";
