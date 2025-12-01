From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fickling: 0.1.4 -> 0.1.5
Date: Mon, 01 Dec 2025 16:57:31 +0000
Message-ID: <466875.patch.6597a60539a8@nixpkgs.nixlore.dev>
In-Reply-To: <466875@nixpkgs.nixlore.dev>
References: <466875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466875/commits/6597a60539a878bf460b0ff4315847b4119a0d1d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/trailofbits/fickling/releases/tag/v0.1.5
DIFF: https://github.com/trailofbits/fickling/compare/v0.1.4...v0.1.5
---
 .../python-modules/fickling/default.nix          | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/fickling/default.nix b/pkgs/development/python-modules/fickling/default.nix
index 1978b17eec50..8222c8ce5a20 100644
--- a/pkgs/development/python-modules/fickling/default.nix
+++ b/pkgs/development/python-modules/fickling/default.nix
@@ -1,40 +1,36 @@
 {
   lib,
-  astunparse,
   buildPythonPackage,
-  distutils,
   fetchFromGitHub,
-  flit-core,
+  hatchling,
   numpy,
   pytestCheckHook,
+  stdlib-list,
   torch,
   torchvision,
-  stdlib-list,
 }:
 
 buildPythonPackage rec {
   pname = "fickling";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "fickling";
     tag = "v${version}";
-    hash = "sha256-EgVtMYPwSVBlw1bmX3qEeUKvEY7Awv6DOB5tgSLG+xQ=";
+    hash = "sha256-ExyjOTpIkDM2PmHxYUbe8xNhhQChqfUqTtsNR8Z7ZEk=";
   };
 
   build-system = [
-    distutils
-    flit-core
+    hatchling
   ];
 
   dependencies = [
-    astunparse
     stdlib-list
   ];
 
-  pythonRelaxDeps = [ "stdlib_list" ];
+  pythonRelaxDeps = [ "stdlib-list" ];
 
   optional-dependencies = {
     torch = [
