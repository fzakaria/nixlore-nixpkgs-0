From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.zigpy-ziggurat: 1.1.1 -> 1.2.0
Date: Fri, 06 Nov 2026 01:23:37 +0000
Message-ID: <583840.patch.9d364afbd1e7@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/9d364afbd1e72237bf71b83c8f4826e4d32d9189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-ziggurat/compare/v1.1.1...v1.2.0

Changelog: https://github.com/zigpy/zigpy-ziggurat/releases/tag/v1.2.0
---
 .../development/python-modules/zigpy-ziggurat/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-ziggurat/default.nix b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
index e66a2938f4e3..d393b9e57ea8 100644
--- a/pkgs/development/python-modules/zigpy-ziggurat/default.nix
+++ b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   aiohttp,
   aiospinel,
-  mashumaro,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
@@ -14,18 +13,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy-ziggurat";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-ziggurat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xde97LKGs7Z/qWhjZSNfFowSsExrQiHkp73DqDCGvLQ=";
+    hash = "sha256-Tf5nAYK/UpqegRFSDCmr0fX40X5BmsLlc+ftggK0Am0=";
   };
 
   postPatch = ''
-    # finds version 0.0.1 instead of 1.0.1
+    # falls back to wrong version
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools-git-versioning<3"' ""
   '';
@@ -41,7 +40,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     aiospinel
-    mashumaro
     zigpy
   ];
 
