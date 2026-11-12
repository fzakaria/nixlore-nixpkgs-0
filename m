From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.habitipy: add pkg-resources-backport
Date: Thu, 12 Nov 2026 10:14:46 +0000
Message-ID: <587110.patch.05fa98fe2b8f@nixpkgs.nixlore.dev>
In-Reply-To: <587110@nixpkgs.nixlore.dev>
References: <587110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587110/commits/05fa98fe2b8fad60a9fd97af60185c9b5cb63f38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/habitipy/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/habitipy/default.nix b/pkgs/development/python-modules/habitipy/default.nix
index 6846b629a29b..08c1d85003b0 100644
--- a/pkgs/development/python-modules/habitipy/default.nix
+++ b/pkgs/development/python-modules/habitipy/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  plumbum,
-  requests,
-  setuptools,
   hypothesis,
+  pkg-resources-backport,
+  plumbum,
   pytestCheckHook,
+  requests,
   responses,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -22,7 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-AEeTCrxLXkokRRnNUfW4y23Qdh8ek1F88GmCPLGb84A=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    pkg-resources-backport
+    setuptools
+  ];
 
   dependencies = [
     plumbum
