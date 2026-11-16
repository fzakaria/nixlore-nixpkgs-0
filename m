From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyhanko-certvalidator: 0.31.4 -> 0.33.0
Date: Mon, 16 Nov 2026 17:45:04 +0000
Message-ID: <589107.patch.23abba127ae0@nixpkgs.nixlore.dev>
In-Reply-To: <589107@nixpkgs.nixlore.dev>
References: <589107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589107/commits/23abba127ae062885ab4f5abc4af32cbb2c0583b
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyhanko-certvalidator/default.nix             | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
index e2a6aa6190e3..088524f5ec5b 100644
--- a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
+++ b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
@@ -5,6 +5,7 @@
   nix-update-script,
 
   asn1crypto,
+  certifi,
   cryptography,
   oscrypto,
   requests,
@@ -19,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhanko-certvalidator";
-  version = "0.31.4";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyhanko";
     tag = "pyhanko-certvalidator/v${finalAttrs.version}";
-    hash = "sha256-PyCVebWLtDeYFDxAE2mZ8tGaVQF60czU8ZyVbSyVONo=";
+    hash = "sha256-od9t6OmCYQ+j5HGTPa44VxNqTgT1S53VTBhjqD5/Ynw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pkgs/pyhanko-certvalidator";
@@ -41,19 +42,25 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     asn1crypto
+    certifi
     cryptography
     oscrypto
-    requests
     uritools
   ];
 
+  optional-dependencies = {
+    requests = [ requests ];
+  };
+
   nativeCheckInputs = [
     aiohttp
     freezegun
     pytest-asyncio
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "pyhanko_certvalidator" ];
 
