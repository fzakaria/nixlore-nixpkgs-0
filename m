From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] Revert "python3Packages.imageio: disable failing test"
Date: Thu, 08 Oct 2026 18:09:32 +0000
Message-ID: <571813.patch.dd63dfd92ca2@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/dd63dfd92ca264e933150b19c2b8346500319eb6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed with the update.

This reverts commit 26600d671a5f1e735fcd73f0755c3a02b722ce80.
---
 pkgs/development/python-modules/imageio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index c36dceec354b..9c7a9349d22b 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -102,11 +102,6 @@ buildPythonPackage rec {
 
   disabledTestMarks = [ "needs_internet" ];
 
-  disabledTests = [
-    # AssertionError
-    "test_planarconfig"
-  ];
-
   # These tests require the old and vulnerable freeimage binaries; skip.
   disabledTestPaths = [ "tests/test_freeimage.py" ];
 
