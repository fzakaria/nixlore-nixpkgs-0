From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioesphomeapi: 46.6.0 -> 46.23.0
Date: Tue, 27 Oct 2026 23:59:53 +0000
Message-ID: <579856.patch.b380ed60202e@nixpkgs.nixlore.dev>
In-Reply-To: <579856@nixpkgs.nixlore.dev>
References: <579856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579856/commits/b380ed60202eac149455b3aba790be05b4e873f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/v46.6.0...v46.23.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v46.23.0
---
 .../python-modules/aioesphomeapi/default.nix      | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 0de932069e5f..96c354a6c63d 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   cython,
@@ -11,6 +12,7 @@
   # dependencies
   aiohappyeyeballs,
   async-interrupt,
+  backports-zstd,
   chacha20poly1305-reuseable,
   cryptography,
   noiseprotocol,
@@ -27,22 +29,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioesphomeapi";
-  version = "46.6.0"; # must track the major version that home-assistant pins
+  version = "46.23.0"; # must track the major version that home-assistant pins
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "aioesphomeapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C2bbgVjuHcGpEm6bJ6zQSm8gMJZkvURBltGMXBYjkh8=";
+    hash = "sha256-7n6K+MY0s2oOvnbUXrZA/PCamfpel1jYZr4RXzH+Y6s=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=83.0.0" setuptools \
-      --replace-fail "Cython>=3.2.9" Cython
-  '';
-
   build-system = [
     setuptools
     cython
@@ -63,6 +59,9 @@ buildPythonPackage (finalAttrs: {
     tzdata
     tzlocal
     zeroconf
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
+    backports-zstd
   ];
 
   nativeCheckInputs = [
