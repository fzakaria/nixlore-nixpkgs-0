From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.bitstring: 4.3.1 -> 5.0.0
Date: Thu, 03 Dec 2026 01:25:39 +0000
Message-ID: <596878.patch.75a6dbf29bb4@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/75a6dbf29bb44eb8e8bf02169b15ee5e3a924f2d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scott-griffiths/bitstring/compare/bitstring-4.3.1...5.0.0

Changelog: https://github.com/scott-griffiths/bitstring/releases/tag/5.0.0
---
 pkgs/development/python-modules/bitstring/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
index 71b04ee82b67..79127e24556a 100644
--- a/pkgs/development/python-modules/bitstring/default.nix
+++ b/pkgs/development/python-modules/bitstring/default.nix
@@ -2,29 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  bitarray,
   setuptools,
+  tibs,
   pytest-benchmark,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "bitstring";
-  version = "4.3.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scott-griffiths";
     repo = "bitstring";
-    tag = "bitstring-${version}";
-    hash = "sha256-ZABAd42h+BqcpKTFV5PxcBN3F8FKV6Qw3rhP13eX57k=";
+    tag = version;
+    hash = "sha256-JDHoUmDlRlTJI2Dd3M6QKFjR0LgC5yroRi9QbhSHm7U=";
   };
 
   pythonRelaxDeps = [ "bitarray" ];
 
   build-system = [ setuptools ];
 
-  dependencies = [ bitarray ];
+  dependencies = [ tibs ];
 
   nativeCheckInputs = [
     pytest-benchmark
