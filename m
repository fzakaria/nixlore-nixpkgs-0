From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.babel: fix test_setuptools_commands test
Date: Wed, 17 Sep 2025 11:35:25 +0000
Message-ID: <443709.patch.c911e28e3912@nixpkgs.nixlore.dev>
In-Reply-To: <443709@nixpkgs.nixlore.dev>
References: <443709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443709/commits/c911e28e391265545af842a8e8407d12832dd8ac
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed with:

debug: OperationError:
debug:  operror-type: Error
debug:  operror-value: unsupported locale setting
(cherry picked from commit f900c01eadb8cc058298656348946763074c6fe0)
---
 pkgs/development/python-modules/babel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index 7d6bb52b5b63..088f52fa6a02 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -10,6 +10,7 @@
 
   # tests
   freezegun,
+  glibcLocales,
   pytestCheckHook,
   pytz,
   tzdata,
@@ -31,6 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
+    glibcLocales
     pytestCheckHook
     # https://github.com/python-babel/babel/issues/988#issuecomment-1521765563
     pytz
