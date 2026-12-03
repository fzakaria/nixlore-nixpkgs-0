From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.python-picnic-api2: 2.0.1 -> 2.0.2
Date: Thu, 03 Dec 2026 01:25:47 +0000
Message-ID: <596878.patch.8ebb9e2c1bee@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/8ebb9e2c1bee9c354a7cc601805f7f4d6b41b261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codesalatdev/python-picnic-api/compare/v2.0.1...v2.0.2

Changelog: https://github.com/codesalatdev/python-picnic-api/releases/tag/v2.0.2
---
 .../python-modules/python-picnic-api2/default.nix         | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-picnic-api2/default.nix b/pkgs/development/python-modules/python-picnic-api2/default.nix
index 2fb0f9419bc7..02793fe59755 100644
--- a/pkgs/development/python-modules/python-picnic-api2/default.nix
+++ b/pkgs/development/python-modules/python-picnic-api2/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-picnic-api2";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codesalatdev";
     repo = "python-picnic-api";
     tag = "v${version}";
-    hash = "sha256-Ft/OEXkiXfsX1Kyi47PzycHk19jEIwYqyG+KP8q8x0I=";
+    hash = "sha256-K/om+IQMz5az9Aix/c0OejercbUHjE7O2sCE/y1mX7g=";
   };
 
   postPatch = lib.optionalString (pythonAtLeast "3.14") ''
@@ -29,6 +29,10 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [
+    "pydantic"
+  ];
+
   dependencies = [
     pydantic
     requests
