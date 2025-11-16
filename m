From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.deploykit: 1.1.1 -> 1.2.1
Date: Sun, 16 Nov 2025 11:37:02 +0000
Message-ID: <462202.patch.073c84f54119@nixpkgs.nixlore.dev>
In-Reply-To: <462202@nixpkgs.nixlore.dev>
References: <462202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462202/commits/073c84f541195a94c1bd55a10272761d134a5922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deploykit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/deploykit/default.nix b/pkgs/development/python-modules/deploykit/default.nix
index 1d45fe591624..b2e1744f00ea 100644
--- a/pkgs/development/python-modules/deploykit/default.nix
+++ b/pkgs/development/python-modules/deploykit/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   bash,
   openssh,
   pytestCheckHook,
@@ -12,8 +12,8 @@
 
 buildPythonPackage rec {
   pname = "deploykit";
-  version = "1.1.1";
-  format = "setuptools";
+  version = "1.2.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -21,10 +21,10 @@ buildPythonPackage rec {
     owner = "numtide";
     repo = "deploykit";
     rev = version;
-    hash = "sha256-7PiXq1bQJ1jswLHNqCDSYZabgfp8HRuRt5YPGzd5Ej0=";
+    hash = "sha256-RONE/oJdNmVjLYdJWDTzyXnmStkLIx92GsydaYYG5O4=";
   };
 
-  buildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
     bash
