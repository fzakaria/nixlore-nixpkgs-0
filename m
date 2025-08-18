From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.word2number: fix build
Date: Mon, 18 Aug 2025 13:54:33 +0000
Message-ID: <434736.patch.e13b04211c27@nixpkgs.nixlore.dev>
In-Reply-To: <434736@nixpkgs.nixlore.dev>
References: <434736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434736/commits/e13b04211c2785c6b9d2ca1f37b29e95549ef7f1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/word2number/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
index fbfc25cf889f..0d5d92686d4d 100644
--- a/pkgs/development/python-modules/word2number/default.nix
+++ b/pkgs/development/python-modules/word2number/default.nix
@@ -5,6 +5,7 @@
   setuptools-scm,
   future,
   python,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -23,7 +24,7 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  dependencies = [
+  dependencies = lib.optionals (pythonOlder "3.13") [
     future
   ];
 
