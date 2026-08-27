From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.opentypespec: use pytestCheckHook instead of unittestCheckHook
Date: Thu, 27 Aug 2026 07:36:02 +0000
Message-ID: <556944.patch.26906496f286@nixpkgs.nixlore.dev>
In-Reply-To: <556944@nixpkgs.nixlore.dev>
References: <556944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556944/commits/26906496f28695c4168c2349bb503abdcca50d96
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not contain any unittests only pytests
---
 pkgs/development/python-modules/opentypespec/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/opentypespec/default.nix b/pkgs/development/python-modules/opentypespec/default.nix
index 19ede7cc71ea..8cde88dffeca 100644
--- a/pkgs/development/python-modules/opentypespec/default.nix
+++ b/pkgs/development/python-modules/opentypespec/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  unittestCheckHook,
   fetchFromGitHub,
+  pytestCheckHook,
   setuptools-scm,
   setuptools,
 }:
@@ -24,12 +24,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TTZZZVtIFMJNeC1R2pvE1dcCEx+U7mBtLq+kBDkI6+Q=";
   };
 
-  nativeCheckInputs = [ unittestCheckHook ];
-  unittestFlagsArray = [
-    "-s"
-    "test"
-    "-v"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Python library for OpenType specification metadata";
