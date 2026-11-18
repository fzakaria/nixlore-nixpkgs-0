From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitrokey: 0.5.0 -> 0.5.1
Date: Wed, 18 Nov 2026 09:01:56 +0000
Message-ID: <589826.patch.01626246b2a3@nixpkgs.nixlore.dev>
In-Reply-To: <589826@nixpkgs.nixlore.dev>
References: <589826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589826/commits/01626246b2a3e87280369cf75d21f927d98ca454
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nitrokey/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index 18a3bee01658..fb788174a1b4 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   poetry-core,
   pytestCheckHook,
   cryptography,
@@ -19,24 +18,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nitrokey";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-sdk-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ACKszYvOD0kt+ws+upxanvv11lKOix59dg25Fzs6Q80=";
+    hash = "sha256-zzdm1A1zlxuMVqAd/KwKFvrDGGyCyHN52OY5iezAr9k=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "compatibility-with-pytest.patch";
-      url = "https://github.com/Nitrokey/nitrokey-sdk-py/commit/c9b2516aa10027d238665ab7718fb474d80a2753.patch?full_index=1";
-      hash = "sha256-3qYlV0RFLM2aJKfnO9WoQkXZuMisdaGuutmkRp33bWc=";
-    })
-  ];
-
   pythonRelaxDeps = [
     "protobuf"
     "hidapi"
