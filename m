From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asyncua: refactor
Date: Sun, 21 Sep 2025 10:43:04 +0000
Message-ID: <444932.patch.8501a2da6bd6@nixpkgs.nixlore.dev>
In-Reply-To: <444932@nixpkgs.nixlore.dev>
References: <444932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444932/commits/8501a2da6bd6dff4191671be823b3cd7e9dac41e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncua/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
index a02509e9130b..f6e9720a5b0a 100644
--- a/pkgs/development/python-modules/asyncua/default.nix
+++ b/pkgs/development/python-modules/asyncua/default.nix
@@ -13,7 +13,6 @@
   pytestCheckHook,
   python-dateutil,
   pythonAtLeast,
-  pythonOlder,
   pytz,
   sortedcontainers,
   typing-extensions,
@@ -24,8 +23,6 @@ buildPythonPackage rec {
   version = "1.1.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "FreeOpcUa";
     repo = "opcua-asyncio";
@@ -80,11 +77,11 @@ buildPythonPackage rec {
     "test_encrypted_private_key_handling_failure"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "OPC UA / IEC 62541 Client and Server for Python";
     homepage = "https://github.com/FreeOpcUa/opcua-asyncio";
     changelog = "https://github.com/FreeOpcUa/opcua-asyncio/releases/tag/${src.tag}";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ harvidsen ];
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ harvidsen ];
   };
 }
