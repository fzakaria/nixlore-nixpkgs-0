From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jenkinsapi: fix build
Date: Thu, 19 Mar 2026 21:49:37 +0000
Message-ID: <501437.patch.3fd025cf5380@nixpkgs.nixlore.dev>
In-Reply-To: <501437@nixpkgs.nixlore.dev>
References: <501437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501437/commits/3fd025cf53808410491f118a9bfb8c50936b4d2c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jenkinsapi/default.nix            | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
index 4a7fec38bdfe..2fd4d7167762 100644
--- a/pkgs/development/python-modules/jenkinsapi/default.nix
+++ b/pkgs/development/python-modules/jenkinsapi/default.nix
@@ -2,14 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  hatchling,
   mock,
-  pbr,
   pytest-mock,
   pytestCheckHook,
   pytz,
   requests,
-  setuptools,
   six,
 }:
 
@@ -25,15 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-1dTcT84cDpP9V4tVrgW2MTYx4jQj0/tZiAuakC+orUQ=";
   };
 
-  nativeBuildInputs = [
-    flit-core
-    pbr
+  build-system = [
+    hatchling
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pytz
     requests
-    setuptools
     six
   ];
 
