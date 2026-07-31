From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dependency-injector: add distutils
Date: Fri, 31 Jul 2026 20:05:54 +0000
Message-ID: <547884.patch.f7aeafe1cf95@nixpkgs.nixlore.dev>
In-Reply-To: <547884@nixpkgs.nixlore.dev>
References: <547884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547884/commits/f7aeafe1cf95b2da1c12b9b2818eb091aa1f8feb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add writableTmpDirAsHomeHook
---
 .../python-modules/dependency-injector/default.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dependency-injector/default.nix b/pkgs/development/python-modules/dependency-injector/default.nix
index b73086c8f337..a5c1a78e34fe 100644
--- a/pkgs/development/python-modules/dependency-injector/default.nix
+++ b/pkgs/development/python-modules/dependency-injector/default.nix
@@ -5,6 +5,7 @@
 
   # build-system
   cython,
+  distutils,
   setuptools,
 
   # optional-dependencies
@@ -21,6 +22,7 @@
   pytest-asyncio,
   pytestCheckHook,
   scipy,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -38,6 +40,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [
     cython
+    distutils
     setuptools
   ];
 
@@ -56,6 +59,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytestCheckHook
     scipy
+    writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
