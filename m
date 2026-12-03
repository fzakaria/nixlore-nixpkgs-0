From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.py-opendisplay: 7.18.1 -> 8.3.1
Date: Thu, 03 Dec 2026 01:25:20 +0000
Message-ID: <596878.patch.195faed9c70a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/195faed9c70aa242dfda5163dbb61c82ff1cbc63
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/py-opendisplay/compare/v7.18.1...v8.3.1

Changelog: https://github.com/OpenDisplay/py-opendisplay/releases/tag/v8.3.1
---
 pkgs/development/python-modules/py-opendisplay/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index 592c0ff10167..ad796f8798c8 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -7,6 +7,7 @@
   bleak-retry-connector,
   cryptography,
   epaper-dithering,
+  hypothesis,
   nrf-ota,
   numpy,
   pillow,
@@ -19,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-opendisplay";
-  version = "7.18.1";
+  version = "8.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qNhOb+3tAsX/ED7YO5SC9N7sMpVWkcKa1sBT+bvtW9w=";
+    hash = "sha256-fDaEMoxCLHyDbznoTGbBeEOYsmjg9gy2nT8f8428Kxg=";
   };
 
   build-system = [ hatchling ];
@@ -50,6 +51,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [ "epaper-dithering" ];
 
   nativeCheckInputs = [
+    hypothesis
     pytestCheckHook
     pytest-asyncio
   ]
