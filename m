From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.pycasperglow: 1.2.0 -> 1.3.0
Date: Thu, 03 Dec 2026 01:25:22 +0000
Message-ID: <596878.patch.cdec24c4c983@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/cdec24c4c983767034b808b8a435a3c54046c417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mikeodr/pycasperglow/compare/v1.2.0...v1.3.0

Changelog: https://github.com/mikeodr/pycasperglow/releases/tag/v1.3.0
---
 .../python-modules/pycasperglow/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycasperglow/default.nix b/pkgs/development/python-modules/pycasperglow/default.nix
index ddc0ca637937..b703cdbb4dc7 100644
--- a/pkgs/development/python-modules/pycasperglow/default.nix
+++ b/pkgs/development/python-modules/pycasperglow/default.nix
@@ -7,21 +7,25 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pycasperglow";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikeodr";
     repo = "pycasperglow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sLjEo8GSGBtx0GDAHQZad5ePQAwzChdmBE5TU+ebuFI=";
+    hash = "sha256-/P9dBdC6WCrjqIkucMynJJQz9kwOpe/On7TOdgmusss=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     bleak
