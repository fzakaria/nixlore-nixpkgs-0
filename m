From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.rst2ansi: 0.1.5 -> 0.1.5-unstable-2025-02-12
Date: Wed, 25 Feb 2026 22:07:37 +0000
Message-ID: <494165.patch.c9238fb39730@nixpkgs.nixlore.dev>
In-Reply-To: <494165@nixpkgs.nixlore.dev>
References: <494165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494165/commits/c9238fb3973095a510eaaa7635cb7c1f4d894c8a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch from GitHub master instead of PyPI to pick up fixes for
docutils >= 0.21 compatibility (removal of error_reporting module)
---
 .../python-modules/rst2ansi/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
index e74e64f800a5..f5e3fd63d1fb 100644
--- a/pkgs/development/python-modules/rst2ansi/default.nix
+++ b/pkgs/development/python-modules/rst2ansi/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   docutils,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "rst2ansi";
-  version = "0.1.5";
+  version = "0.1.5-unstable-2025-02-12";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Gxf7mmKNQPV5M60aOqlSNGREvgaUaVCOc+lQYNoz/m8=";
+  src = fetchFromGitHub {
+    owner = "Snaipe";
+    repo = "python-rst2ansi";
+    rev = "3728e16f8b8b1dc338e5df90ba2c4a93ee054b3f";
+    hash = "sha256-V7tl/YJcPvEgBfH334t6CU7OXKQqBqRo/zZPiOlyCmE=";
   };
 
   propagatedBuildInputs = [ docutils ];
