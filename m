From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wapiti-swagger: 0.1.9 -> 0.2.0
Date: Thu, 26 Nov 2026 08:41:07 +0000
Message-ID: <593495.patch.6decf82c9de7@nixpkgs.nixlore.dev>
In-Reply-To: <593495@nixpkgs.nixlore.dev>
References: <593495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593495/commits/6decf82c9de78cf92cedfdcc9ccd2aeeff741290
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wapiti-swagger/default.nix         | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/wapiti-swagger/default.nix b/pkgs/development/python-modules/wapiti-swagger/default.nix
index 16e6668ebdc3..58237edf8494 100644
--- a/pkgs/development/python-modules/wapiti-swagger/default.nix
+++ b/pkgs/development/python-modules/wapiti-swagger/default.nix
@@ -7,16 +7,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wapiti-swagger";
-  version = "0.1.9";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti_swagger";
-    tag = version;
-    hash = "sha256-On4R5+9+6w8CdZYQ8oxAfuxWTQZotkxjrIf497lETfw=";
+    tag = finalAttrs.version;
+    hash = "sha256-TB0nxzAIeroYP2LjgIP2PzJNFem8Rw1ao7wTlPBHCfE=";
   };
 
   build-system = [
@@ -36,7 +36,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for parsing and generating request bodies from Swagger/OpenAPI specifications";
     homepage = "https://github.com/wapiti-scanner/wapiti_swagger";
+    changelog = "https://github.com/wapiti-scanner/wapiti_swagger/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
