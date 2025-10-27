From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.structlog: 25.4.0 -> 25.5.0
Date: Mon, 27 Oct 2025 16:46:36 +0000
Message-ID: <456243.patch.218a9c62dd34@nixpkgs.nixlore.dev>
In-Reply-To: <456243@nixpkgs.nixlore.dev>
References: <456243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456243/commits/218a9c62dd3480a894ce5c4d259496c7a9fbec65
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hynek/structlog/compare/25.4.0...25.5.0

Changelog: https://github.com/hynek/structlog/blob/25.5.0/CHANGELOG.md
---
 .../python-modules/structlog/default.nix      | 20 ++++---------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/structlog/default.nix b/pkgs/development/python-modules/structlog/default.nix
index d7df69bc30a1..10c60fc80aff 100644
--- a/pkgs/development/python-modules/structlog/default.nix
+++ b/pkgs/development/python-modules/structlog/default.nix
@@ -1,31 +1,25 @@
 {
   lib,
-  better-exceptions,
   buildPythonPackage,
   fetchFromGitHub,
-  freezegun,
-  greenlet,
   hatch-fancy-pypi-readme,
   hatch-vcs,
   hatchling,
-  pretend,
   pytest-asyncio,
   pytestCheckHook,
-  rich,
-  simplejson,
-  twisted,
+  time-machine,
 }:
 
 buildPythonPackage rec {
   pname = "structlog";
-  version = "25.4.0";
+  version = "25.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "structlog";
     tag = version;
-    hash = "sha256-iNnUogcICQJvHBZO2J8uk4NleQY/ra3ZzxQgnSRKr30=";
+    hash = "sha256-dY18eZ7IEzP/eKR7d2CjpTRr2KfXy+YmeZMueHkLSQY=";
   };
 
   build-system = [
@@ -35,15 +29,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    better-exceptions
-    freezegun
-    greenlet
-    pretend
     pytest-asyncio
     pytestCheckHook
-    rich
-    simplejson
-    twisted
+    time-machine
   ];
 
   pythonImportsCheck = [ "structlog" ];
