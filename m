From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.http-message-signatures: use pyproject, unbreak
Date: Wed, 03 Sep 2025 20:11:51 +0000
Message-ID: <439960.patch.a5a00a797379@nixpkgs.nixlore.dev>
In-Reply-To: <439960@nixpkgs.nixlore.dev>
References: <439960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439960/commits/a5a00a7973799e036239f4eef5da229acdf3e7d3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305645816
---
 .../http-message-signatures/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index c5877acb8119..87362685ceb4 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -3,19 +3,19 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
-  http-sfv,
   pytestCheckHook,
   pythonOlder,
-  setuptools-scm,
+  hatchling,
+  hatch-vcs,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "http-message-signatures";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pyauth";
@@ -24,11 +24,13 @@ buildPythonPackage rec {
     hash = "sha256-vPZeAS3hR7Bmj2FtME+V9WU3TViBndrBb9GLkdMVh2Q=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   propagatedBuildInputs = [
     cryptography
-    http-sfv
   ];
 
   nativeCheckInputs = [
