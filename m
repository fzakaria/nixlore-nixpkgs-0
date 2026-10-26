From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.dulwich: migrate to writableTmpDirAsHomeHook
Date: Mon, 26 Oct 2026 18:37:21 +0000
Message-ID: <579339.patch.53596714918a@nixpkgs.nixlore.dev>
In-Reply-To: <579339@nixpkgs.nixlore.dev>
References: <579339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579339/commits/53596714918ae793e623769e91ac762cc223967c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 144edcbe74601a357a38051efbb809427793f1f0)
---
 pkgs/development/python-modules/dulwich/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index 89257a8fc291..bd4f109e98e7 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -16,11 +16,12 @@
   paramiko,
   pytestCheckHook,
   rich,
-  rustPlatform,
   rustc,
-  setuptools,
+  rustPlatform,
   setuptools-rust,
+  setuptools,
   urllib3,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -75,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     glibcLocales
     openssh # for ssh-keygen
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
@@ -85,10 +87,6 @@ buildPythonPackage (finalAttrs: {
     "SharedRepositoryTests"
   ];
 
-  preCheck = ''
-    export TMPDIR=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # AssertionError: GPGMEError not raised
     "tests/test_signature.py::GPGSignatureVendorTests::test_verify_invalid_signature"
