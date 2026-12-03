From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.python-roborock: 7.15.2 -> 7.26.1
Date: Thu, 03 Dec 2026 01:25:49 +0000
Message-ID: <596878.patch.624f697fdf22@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/624f697fdf226cf011111408f861181820660b89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.15.2...v7.26.1

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.26.1/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix        | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index a93470be1027..818ef652747a 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -17,6 +17,7 @@
   pyrate-limiter,
   pyshark,
   pytest-asyncio,
+  pytest-benchmark,
   pytestCheckHook,
   pyyaml,
   vacuum-map-parser-roborock,
@@ -28,21 +29,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.15.2";
+  version = "7.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9sfmdBws/F1D0tDGVr7YyzK7vr9AYYPJ5nfcrtyduiE=";
+    hash = "sha256-4PHNnlFauzD8SAQ/OYTszAdH5BEjcjFBkavasSr7diI=";
   };
 
-  pythonRelaxDeps = [
-    "protobuf"
-    "pycryptodome"
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -68,6 +64,7 @@ buildPythonPackage (finalAttrs: {
     aioresponses
     freezegun
     pytest-asyncio
+    pytest-benchmark
     pytestCheckHook
     syrupy_5
     writableTmpDirAsHomeHook
