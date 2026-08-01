From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] Revert "python3Packages.pyobjc-framework-Cocoa: work around `ld64` hardening issue"
Date: Sat, 01 Aug 2026 11:11:15 +0000
Message-ID: <548043.patch.4e2d29b83e12@nixpkgs.nixlore.dev>
In-Reply-To: <548043@nixpkgs.nixlore.dev>
References: <548043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548043/commits/4e2d29b83e12867c1501fa1d7dff0542ee6fdb60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13f5d58519e3052a97c71d8d1d63a700eb133cb4.
---
 .../python-modules/pyobjc-framework-Cocoa/default.nix    | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
index 31fec380115c..f6af5aca2f54 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
@@ -5,9 +5,6 @@
   lib,
   pyobjc-core,
   setuptools,
-  # TODO: Clean up on `staging`.
-  stdenv,
-  llvmPackages,
 }:
 
 buildPythonPackage rec {
@@ -28,10 +25,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     darwin.DarwinTools # sw_vers
-  ]
-  # TODO: Clean up on `staging`.
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    llvmPackages.lld
   ];
 
   # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
@@ -50,8 +43,6 @@ buildPythonPackage rec {
     "-I${darwin.libffi.dev}/include"
     "-Wno-error=unused-command-line-argument"
   ];
-  # TODO: Clean up on `staging`.
-  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
 
   pythonImportsCheck = [
     "Cocoa"
