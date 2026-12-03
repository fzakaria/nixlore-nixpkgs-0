From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.hueble: 2.3.0 -> 2.4.1
Date: Thu, 03 Dec 2026 01:25:06 +0000
Message-ID: <596878.patch.75c7e5f15b07@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/75c7e5f15b0752d93a41da4ce551eb7e3b8285fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flip-dots/HueBLE/compare/v2.3.0...v2.4.1

Changelog: https://github.com/flip-dots/HueBLE/blob/v2.4.1/CHANGELOG.rst
---
 pkgs/development/python-modules/hueble/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hueble/default.nix b/pkgs/development/python-modules/hueble/default.nix
index 71bb1a2fcd28..a9c19516c38b 100644
--- a/pkgs/development/python-modules/hueble/default.nix
+++ b/pkgs/development/python-modules/hueble/default.nix
@@ -5,20 +5,23 @@
   setuptools,
   bleak,
   bleak-retry-connector,
+  construct,
+  dbus-fast,
   pytest-asyncio,
   pytestCheckHook,
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "hueble";
-  version = "2.3.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flip-dots";
     repo = "HueBLE";
     tag = "v${version}";
-    hash = "sha256-a6lWgcRI+0PvTZ7D2g/c6lbDi+VDUSysjox0032J9qE=";
+    hash = "sha256-+d81XiZ5Ue8XO/SuztD6GMx3WHsCbOfr2XPfDsdY5Ss=";
   };
 
   build-system = [ setuptools ];
@@ -26,6 +29,10 @@ buildPythonPackage rec {
   dependencies = [
     bleak
     bleak-retry-connector
+    construct
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus-fast
   ];
 
   pythonImportsCheck = [ "HueBLE" ];
