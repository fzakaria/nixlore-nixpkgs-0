From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.easydict: migrate to pyproject
Date: Sun, 07 Jun 2026 15:51:18 +0000
Message-ID: <529174.patch.557644f1b6da@nixpkgs.nixlore.dev>
In-Reply-To: <529174@nixpkgs.nixlore.dev>
References: <529174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529174/commits/557644f1b6da2cf4e94e8156019cc14816960c96
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easydict/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/easydict/default.nix b/pkgs/development/python-modules/easydict/default.nix
index 1f3d611bef7b..3e2ae4397b64 100644
--- a/pkgs/development/python-modules/easydict/default.nix
+++ b/pkgs/development/python-modules/easydict/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "easydict";
   version = "1.13";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -16,6 +17,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-sRNd7bxByAEOK8H3fsl0TH+qQrzhoch0FnkUSdbId4A=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   doCheck = false; # No tests in archive
 
   pythonImportsCheck = [ "easydict" ];
