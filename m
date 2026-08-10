From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykeepass: 4.1.1.post1 -> 4.2.0
Date: Mon, 10 Aug 2026 00:42:28 +0000
Message-ID: <550955.patch.0461bc85b7d2@nixpkgs.nixlore.dev>
In-Reply-To: <550955@nixpkgs.nixlore.dev>
References: <550955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550955/commits/0461bc85b7d23f5212454ba71de4fa8e004fea95
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libkeepass/pykeepass/compare/v4.1.1.post1...v4.2.0

Changelog: https://github.com/libkeepass/pykeepass/blob/v4.2.0/CHANGELOG.rst
---
 .../python-modules/pykeepass/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index 8de93163936f..a8986739b374 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -5,22 +5,23 @@
   setuptools,
   argon2-cffi,
   construct,
+  importlib-metadata,
   lxml,
   pycryptodomex,
   pyotp,
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pykeepass";
-  version = "4.1.1.post1";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libkeepass";
     repo = "pykeepass";
-    tag = "v${version}";
-    hash = "sha256-DeEz3zrUK3cXIvMK/32Zn3FPiNsenhpAb17Zgel826s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MGlkpnWTBO7m3u1v8yZiKMtXnEv+rsy6+J1mJILdx0I=";
   };
 
   build-system = [ setuptools ];
@@ -28,14 +29,15 @@ buildPythonPackage rec {
   dependencies = [
     argon2-cffi
     construct
+    importlib-metadata
     lxml
     pycryptodomex
+    pyotp
   ];
 
   propagatedNativeBuildInputs = [ argon2-cffi ];
 
   nativeCheckInputs = [
-    pyotp
     unittestCheckHook
   ];
 
@@ -43,9 +45,9 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/libkeepass/pykeepass";
-    changelog = "https://github.com/libkeepass/pykeepass/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/libkeepass/pykeepass/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Python library to interact with keepass databases (supports KDBX3 and KDBX4)";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
