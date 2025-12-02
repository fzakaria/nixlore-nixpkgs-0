From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bcrypt: add checkBinaryArchHook for cross-compilation
Date: Tue, 02 Dec 2025 16:03:53 +0000
Message-ID: <467183.patch.f400b88200ec@nixpkgs.nixlore.dev>
In-Reply-To: <467183@nixpkgs.nixlore.dev>
References: <467183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467183/commits/f400b88200ec3c4687752ca589a0214907d399ba
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the checkBinaryArchHook when cross-compiling to verify the
built binaries match the target architecture.
---
 pkgs/development/python-modules/bcrypt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index b50cb3faef22..2380c7644c8a 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cargo,
   rustPlatform,
@@ -8,6 +9,7 @@
   setuptools-rust,
   fetchFromGitHub,
   pytestCheckHook,
+  checkBinaryArchHook,
   # for passthru.tests
   asyncssh,
   django_4,
@@ -48,6 +50,9 @@ buildPythonPackage rec {
     rustPlatform.cargoSetupHook
     cargo
     rustc
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    checkBinaryArchHook
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
