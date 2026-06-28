From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/49] Revert "python{313,314}Packages.pyobjc-core: work around `ld64` hardening issue"
Date: Sun, 28 Jun 2026 16:54:22 +0000
Message-ID: <536365.patch.c00cb4542ad5@nixpkgs.nixlore.dev>
In-Reply-To: <536365@nixpkgs.nixlore.dev>
References: <536365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536365/commits/c00cb4542ad52c633888d0da93460edc3934fca5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ld64 issue has been fixed.

This reverts commit 2c0e8d977ae15f20f251167091b61e5a3e62bc27.
---
 pkgs/development/python-modules/pyobjc-core/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
index 278ad48196d8..e07a01289f74 100644
--- a/pkgs/development/python-modules/pyobjc-core/default.nix
+++ b/pkgs/development/python-modules/pyobjc-core/default.nix
@@ -4,9 +4,6 @@
   fetchFromGitHub,
   lib,
   setuptools,
-
-  # TODO: Clean up on `staging`.
-  llvmPackages,
 }:
 
 buildPythonPackage rec {
@@ -31,9 +28,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     darwin.DarwinTools # sw_vers
-
-    # TODO: Clean up on `staging`.
-    llvmPackages.lld
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
@@ -42,9 +36,6 @@ buildPythonPackage rec {
     "-Wno-error=unused-command-line-argument"
   ];
 
-  # TODO: Clean up on `staging`.
-  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
-
   pythonImportsCheck = [ "objc" ];
 
   meta = {
