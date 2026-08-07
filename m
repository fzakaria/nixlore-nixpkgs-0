From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.python-picnic-api2: 1.3.4 -> 2.0.1
Date: Fri, 07 Aug 2026 20:59:30 +0000
Message-ID: <550308.patch.b763a0486748@nixpkgs.nixlore.dev>
In-Reply-To: <550308@nixpkgs.nixlore.dev>
References: <550308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550308/commits/b763a0486748c91b43656cdeb00b75a8120e84cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codesalatdev/python-picnic-api/compare/v1.3.4...v2.0.1

Changelog: https://github.com/codesalatdev/python-picnic-api/releases/tag/v2.0.1
---
 .../python-modules/python-picnic-api2/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-picnic-api2/default.nix b/pkgs/development/python-modules/python-picnic-api2/default.nix
index c2466eaddc56..2fb0f9419bc7 100644
--- a/pkgs/development/python-modules/python-picnic-api2/default.nix
+++ b/pkgs/development/python-modules/python-picnic-api2/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   hatchling,
   lib,
+  pydantic,
   pytestCheckHook,
   pythonAtLeast,
   requests,
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-picnic-api2";
-  version = "1.3.4";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codesalatdev";
     repo = "python-picnic-api";
     tag = "v${version}";
-    hash = "sha256-ytzzGr/z0jrsudtCBrcvGITo4DxxC8JCmSmQ8ybeomM=";
+    hash = "sha256-Ft/OEXkiXfsX1Kyi47PzycHk19jEIwYqyG+KP8q8x0I=";
   };
 
   postPatch = lib.optionalString (pythonAtLeast "3.14") ''
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
+    pydantic
     requests
     typing-extensions
   ];
