From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiosonos: enable tests
Date: Tue, 17 Nov 2026 21:01:20 +0000
Message-ID: <589635.patch.a7848501cf7d@nixpkgs.nixlore.dev>
In-Reply-To: <589635@nixpkgs.nixlore.dev>
References: <589635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589635/commits/a7848501cf7da25f65dc671f1be340decf436c1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonos/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 8fc47baf7790..94b5dd69a1d6 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -8,6 +8,9 @@
   fetchFromGitHub,
   orjson,
   pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -35,7 +38,11 @@ buildPythonPackage (finalAttrs: {
     brotli
   ];
 
-  doCheck = false; # no tests
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "aiosonos"
