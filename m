From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.adsbcot: 9.0.1 -> 9.2.2
Date: Tue, 17 Nov 2026 05:43:15 +0000
Message-ID: <589337.patch.c83bb8902a02@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337/commits/c83bb8902a0235a6ac867a06928f77d04ab5315e
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adsbcot/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/adsbcot/default.nix b/pkgs/development/python-modules/adsbcot/default.nix
index e103ff98202b..902c6da7868b 100644
--- a/pkgs/development/python-modules/adsbcot/default.nix
+++ b/pkgs/development/python-modules/adsbcot/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pytestCheckHook,
   pytest-asyncio,
+  aiohttp,
   pytak,
   aircot,
   websockets,
@@ -12,19 +13,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adsbcot";
-  version = "9.0.1";
+  version = "9.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snstac";
     repo = "adsbcot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pOSeWwNrqF4OGL/b6cz8W1+e+jz7ShmoF5WEcKl3y2E=";
+    hash = "sha256-kRmkjrGhQaP3goFZoLdWm5RKrQEMeNPCqr1oLVTBgQw=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     pytak
     aircot
     websockets
@@ -37,12 +39,6 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
   ];
 
-  disabledTests = [
-    # broken upstream, see https://github.com/snstac/adsbcot/issues/61
-    "test_adsb_to_cot_xml"
-    "test_adsb_to_cot_with_known_craft"
-  ];
-
   pythonImportsCheck = [ "adsbcot" ];
 
   meta = {
