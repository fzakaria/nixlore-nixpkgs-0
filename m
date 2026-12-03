From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.stookwijzer: 1.6.2 -> 1.7.1
Date: Thu, 03 Dec 2026 01:26:00 +0000
Message-ID: <596878.patch.05a39945962a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/05a39945962a470c710e53945aa27e6c7cc55912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwestenberg/stookwijzer/compare/v1.6.2...v1.7.1

Changelog: https://github.com/fwestenberg/stookwijzer/releases/tag/v1.7.1
---
 .../python-modules/stookwijzer/default.nix           | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/stookwijzer/default.nix b/pkgs/development/python-modules/stookwijzer/default.nix
index 6e4b0274689f..0143c7a42b67 100644
--- a/pkgs/development/python-modules/stookwijzer/default.nix
+++ b/pkgs/development/python-modules/stookwijzer/default.nix
@@ -4,32 +4,36 @@
   fetchFromGitHub,
   setuptools,
   aiohttp,
+  pillow,
   pytz,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "stookwijzer";
-  version = "1.6.2";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fwestenberg";
     repo = "stookwijzer";
     tag = "v${version}";
-    hash = "sha256-g6vn60uSxvSB0zcJEl9rhwcKe/FA/TksURNZhcFzXso=";
+    hash = "sha256-cUij74Fz/Xf8dxXwytrfafhJFGe9s9FUVeFfQmZxxEs=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    pillow
     pytz
   ];
 
   pythonImportsCheck = [ "stookwijzer" ];
 
-  # upstream has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   meta = {
     changelog = "https://github.com/fwestenberg/stookwijzer/releases/tag/${src.tag}";
