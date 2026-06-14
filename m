From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.yubico-client: modernize
Date: Sun, 14 Jun 2026 12:39:19 +0000
Message-ID: <531645.patch.9b07f7bd5785@nixpkgs.nixlore.dev>
In-Reply-To: <531645@nixpkgs.nixlore.dev>
References: <531645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531645/commits/9b07f7bd57852f73255cd98a0ddd9c8301f4f3b4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yubico-client/default.nix         | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
index f6b9040df60f..f237e955cf9e 100644
--- a/pkgs/development/python-modules/yubico-client/default.nix
+++ b/pkgs/development/python-modules/yubico-client/default.nix
@@ -6,14 +6,16 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "yubico-client";
   version = "1.13.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "e3b86cd2a123105edfacad40551c7b26e9c1193d81ffe168ee704ebfd3d11162";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-47hs0qEjEF7frK1AVRx7JunBGT2B/+Fo7nBOv9PREWI=";
   };
 
   build-system = [ setuptools ];
@@ -23,9 +25,11 @@ buildPythonPackage rec {
   # pypi package missing test_utils and github releases is behind
   doCheck = false;
 
+  pythonImportsCheck = [ "yubico_client" ];
+
   meta = {
     description = "Verifying Yubico OTPs based on the validation protocol version 2.0";
     homepage = "https://github.com/Kami/python-yubico-client/";
     license = lib.licenses.bsd3;
   };
-}
+})
