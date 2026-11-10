From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.orjson: 3.12.0 -> 3.13.0
Date: Tue, 10 Nov 2026 20:45:14 +0000
Message-ID: <586382.patch.6add7354e4d6@nixpkgs.nixlore.dev>
In-Reply-To: <586382@nixpkgs.nixlore.dev>
References: <586382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586382/commits/6add7354e4d6ca530682f32ae726735ab21a2e47
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ijl/orjson/compare/3.12.0...3.13.0

Changelog: https://github.com/ijl/orjson/blob/3.13.0/CHANGELOG.md
---
 .../python-modules/orjson/default.nix            | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index c81c701704c4..d2d43d50c938 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -6,7 +6,6 @@
 
   # build-system
   rustPlatform,
-  cffi,
 
   # native dependencies
   libiconv,
@@ -17,7 +16,6 @@
   pytestCheckHook,
   python-dateutil,
   pytz,
-  xxhash,
 
   # for passthru.tests
   falcon,
@@ -29,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "orjson";
-  version = "3.12.0";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ijl";
     repo = "orjson";
     tag = version;
-    hash = "sha256-pmp8j6035L46ejDOkz9aQnMdX48MFFmNHM3k5TW6kqM=";
+    hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
   };
 
   patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -46,16 +44,13 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-h0zx3D4gVvPhHX4ziXUL4eKJEKlYOAj+9wiRbV2yuRw=";
+    hash = "sha256-2D+P3TyJkJuLexikbwJZ9Og9dIoQVEKTtIp3xPT2VYM=";
   };
 
-  nativeBuildInputs = [
-    cffi
-  ]
-  ++ (with rustPlatform; [
+  nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
-  ]);
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
@@ -65,7 +60,6 @@ buildPythonPackage rec {
     pytestCheckHook
     python-dateutil
     pytz
-    xxhash
   ];
 
   pythonImportsCheck = [ "orjson" ];
