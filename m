From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python313Packages.word2number: fix build
Date: Wed, 20 Aug 2025 16:39:24 +0000
Message-ID: <435318.patch.985439714b92@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/985439714b920bac6b137ec6e957f2c04ca9a082
X-GitHub-Login: MultisampledNight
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
 
