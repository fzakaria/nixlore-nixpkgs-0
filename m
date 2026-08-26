From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.zigpy-xbee: 0.21.1 -> 0.22.0
Date: Wed, 26 Aug 2026 21:56:29 +0000
Message-ID: <556840.patch.793916df1393@nixpkgs.nixlore.dev>
In-Reply-To: <556840@nixpkgs.nixlore.dev>
References: <556840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556840/commits/793916df1393c090260382fb0f66a08a0a2341fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-xbee/compare/0.21.1...0.22.0

Changelog: https://github.com/zigpy/zigpy-xbee/releases/tag/0.22.0
---
 pkgs/development/python-modules/zigpy-xbee/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index d58a27f82ded..fbdcfe5d3d8f 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -5,21 +5,20 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
-  pyserial-asyncio-fast,
   setuptools,
   zigpy,
 }:
 
 buildPythonPackage rec {
   pname = "zigpy-xbee";
-  version = "0.21.1";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-xbee";
     tag = version;
-    hash = "sha256-ALwhl9WUDkv0POufF/G/rZrn+ITbMdh6y86lShy6ZTg=";
+    hash = "sha256-ni+YY8MGPik8/qxAKlY1loAbRBFcdOch1qT4xvN1Kyc=";
   };
 
   postPatch = ''
@@ -37,14 +36,9 @@ buildPythonPackage rec {
     zigpy
   ];
 
-  # lacking zigpy 2.0 compat
-  # https://github.com/zigpy/zigpy-xbee/pull/179
-  doCheck = false;
-
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-    pyserial-asyncio-fast
   ];
 
   disabledTests = [
