From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.txi2p-tahoe: disable on python 3.14
Date: Mon, 26 Jan 2026 00:58:04 +0000
Message-ID: <483830.patch.a0bb02305600@nixpkgs.nixlore.dev>
In-Reply-To: <483830@nixpkgs.nixlore.dev>
References: <483830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483830/commits/a0bb02305600203463074ee98ed8852084ec2a71
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

194/263 tests fail on python 3.14
---
 pkgs/development/python-modules/txi2p-tahoe/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txi2p-tahoe/default.nix b/pkgs/development/python-modules/txi2p-tahoe/default.nix
index fe85d03a3da9..5ad109de1e41 100644
--- a/pkgs/development/python-modules/txi2p-tahoe/default.nix
+++ b/pkgs/development/python-modules/txi2p-tahoe/default.nix
@@ -2,17 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   setuptools-scm,
   parsley,
-  twisted,
   python,
+  twisted,
 }:
 
 buildPythonPackage rec {
   pname = "txi2p-tahoe";
   version = "0.3.7";
-
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -22,6 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-u/IOhxK9jWC/tTKKLsc4PexbCuki+yEtMNw7LuQKmuk=";
   };
 
+  # 194/263 tests fail on python 3.14
+  # https://github.com/tahoe-lafs/txi2p/issues/10
+  disabled = pythonAtLeast "3.14";
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
