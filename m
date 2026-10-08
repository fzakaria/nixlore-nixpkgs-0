From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.djangorestframework: also skip broken test on Django 5
Date: Thu, 08 Oct 2026 18:10:03 +0000
Message-ID: <571813.patch.8ec22dc6124b@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/8ec22dc6124b4924a03225ec4721f0253406d975
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably the change that broke it got backported.
---
 pkgs/development/python-modules/djangorestframework/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 1fb8bfbccb91..62c19564ebfc 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.complete;
 
-  disabledTestPaths = lib.optionals (lib.versionAtLeast django.version "6") [
+  disabledTestPaths = lib.optionals (lib.versionAtLeast django.version "5") [
     # AssertionError: assert '�\\u0125\\u01a6.txt' == 'ÀĥƦ.txt'"
     "tests/test_parsers.py::TestFileUploadParser::test_get_encoded_filename"
   ];
