From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xmljson: modernize
Date: Mon, 22 Jun 2026 16:28:44 +0000
Message-ID: <534302.patch.6d2a35bbf020@nixpkgs.nixlore.dev>
In-Reply-To: <534302@nixpkgs.nixlore.dev>
References: <534302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534302/commits/6d2a35bbf0204bdf201279253d7c33a2d1f1b55e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmljson/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xmljson/default.nix b/pkgs/development/python-modules/xmljson/default.nix
index 79701ad7f75a..e4cf1e3e6d05 100644
--- a/pkgs/development/python-modules/xmljson/default.nix
+++ b/pkgs/development/python-modules/xmljson/default.nix
@@ -6,20 +6,24 @@
   lxml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xmljson";
   version = "0.2.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "b4158e66aa1e62ee39f7f80eb2fe4f767670ba3c0d5de9804420dc53427fdec8";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-tBWOZqoeYu459/gOsv5PdnZwujwNXemARCDcU0J/3sg=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ lxml ];
 
+  pythonImportsCheck = [ "xmljson" ];
+
   meta = {
     description = "Converts XML into dictionary structures and vice-versa";
     mainProgram = "xml2json";
@@ -27,4 +31,4 @@ buildPythonPackage rec {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ rakesh4g ];
   };
-}
+})
