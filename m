From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.cantools: migrate to finalAttrs
Date: Wed, 25 Mar 2026 21:42:53 +0000
Message-ID: <503516.patch.19e02ec00d3a@nixpkgs.nixlore.dev>
In-Reply-To: <503516@nixpkgs.nixlore.dev>
References: <503516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503516/commits/19e02ec00d3a5033f32b24a34c087e68ff637fe9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cantools/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
index 91a7bc4b81ae..97a441062849 100644
--- a/pkgs/development/python-modules/cantools/default.nix
+++ b/pkgs/development/python-modules/cantools/default.nix
@@ -16,13 +16,13 @@
   textparser,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cantools";
   version = "41.3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-VRuYBZLGbmsSX4xF8Styb6hzUrKTG5AmsHY2o3dQSp4=";
   };
 
@@ -47,16 +47,16 @@ buildPythonPackage rec {
     pytest-freezegun
     pytestCheckHook
   ]
-  ++ optional-dependencies.plot;
+  ++ finalAttrs.passthru.optional-dependencies.plot;
 
   pythonImportsCheck = [ "cantools" ];
 
   meta = {
     description = "Tools to work with CAN bus";
     homepage = "https://github.com/cantools/cantools";
-    changelog = "https://github.com/cantools/cantools/releases/tag/${version}";
+    changelog = "https://github.com/cantools/cantools/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gray-heron ];
     mainProgram = "cantools";
   };
-}
+})
