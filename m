From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitrokey: 0.4.2 -> 0.5.0
Date: Tue, 29 Sep 2026 21:55:10 +0000
Message-ID: <568396.patch.48928c46d819@nixpkgs.nixlore.dev>
In-Reply-To: <568396@nixpkgs.nixlore.dev>
References: <568396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568396/commits/48928c46d819dacd2af1fa728d020e010535167c
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nitrokey/default.nix       | 40 ++++++++++++++-----
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index 1b09ee0f9a31..18a3bee01658 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  fetchpatch2,
   poetry-core,
+  pytestCheckHook,
   cryptography,
   fido2,
   requests,
@@ -12,18 +14,29 @@
   semver,
   crcmod,
   hidapi,
+  pyscard,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nitrokey";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZyB5gNZc5HxohZypc/198PPBxqG9URscQfXYAWzs7n8=";
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-sdk-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACKszYvOD0kt+ws+upxanvv11lKOix59dg25Fzs6Q80=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "compatibility-with-pytest.patch";
+      url = "https://github.com/Nitrokey/nitrokey-sdk-py/commit/c9b2516aa10027d238665ab7718fb474d80a2753.patch?full_index=1";
+      hash = "sha256-3qYlV0RFLM2aJKfnO9WoQkXZuMisdaGuutmkRp33bWc=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "protobuf"
     "hidapi"
@@ -43,19 +56,26 @@ buildPythonPackage rec {
     pyserial
   ];
 
-  # no tests
-  doCheck = false;
+  optional-dependencies = {
+    ccid = [
+      pyscard
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "nitrokey" ];
 
   meta = {
     description = "Python SDK for Nitrokey devices";
     homepage = "https://github.com/Nitrokey/nitrokey-sdk-py";
-    changelog = "https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v${version}";
+    changelog = "https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
     ];
     maintainers = with lib.maintainers; [ panicgh ];
   };
-}
+})
