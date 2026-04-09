From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiotractive: migrate to finalAttrs
Date: Thu, 09 Apr 2026 18:06:35 +0000
Message-ID: <508384.patch.16db4521ceb4@nixpkgs.nixlore.dev>
In-Reply-To: <508384@nixpkgs.nixlore.dev>
References: <508384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508384/commits/16db4521ceb4298a9b16f37384b3a0dbf13d38f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiotractive/default.nix           | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index 98d48aa5aa4f..32169475b486 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -8,7 +8,7 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiotractive";
   version = "1.0.2";
   pyproject = true;
@@ -16,15 +16,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiotractive";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Tr8USF7GF9CMOcjy62e+oTu4k/1jIAOsZmWTFWEzJvk=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "orjson"
-  ];
+  pythonRelaxDeps = [ "orjson" ];
 
   dependencies = [
     aiohttp
@@ -40,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for the Tractive REST API";
     homepage = "https://github.com/zhulik/aiotractive";
-    changelog = "https://github.com/zhulik/aiotractive/releases/tag/${src.tag}";
+    changelog = "https://github.com/zhulik/aiotractive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
