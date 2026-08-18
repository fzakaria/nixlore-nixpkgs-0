From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] python3Packages.pony: 0.7.19 -> 0.7.20
Date: Tue, 18 Aug 2026 15:18:23 +0000
Message-ID: <553966.patch.254a5a5f88c3@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/254a5a5f88c3015bd77ec0a7ab65cd61ba182d80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ponyorm/pony/compare/v0.7.19...v0.7.20

Changelog: https://github.com/ponyorm/pony/releases/tag/vv0.7.20
---
 pkgs/development/python-modules/pony/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pony/default.nix b/pkgs/development/python-modules/pony/default.nix
index f32e33bbc61d..72177d6699f6 100644
--- a/pkgs/development/python-modules/pony/default.nix
+++ b/pkgs/development/python-modules/pony/default.nix
@@ -3,22 +3,19 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonAtLeast,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pony";
-  version = "0.7.19";
+  version = "0.7.20";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "ponyorm";
     repo = "pony";
-    tag = "v${version}";
-    hash = "sha256-fYzwdHRB9QrIJPEk8dqtPggSnJeugDyC9zQSM6u3rN0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/qSpgC3ka1dFxqh2ihVffEUTtAB9lxEvOcFDXLmBRf8=";
   };
 
   build-system = [ setuptools ];
@@ -43,11 +40,11 @@ buildPythonPackage rec {
   meta = {
     description = "Library for advanced object-relational mapping";
     homepage = "https://ponyorm.org/";
-    changelog = "https://github.com/ponyorm/pony/releases/tag/v${version}";
+    changelog = "https://github.com/ponyorm/pony/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       d-goldin
       xvapx
     ];
   };
-}
+})
