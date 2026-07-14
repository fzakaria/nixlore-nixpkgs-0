From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.fava: relax simplejson constraint
Date: Tue, 14 Jul 2026 15:39:23 +0000
Message-ID: <541843.patch.8716c6e323a7@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/8716c6e323a7972cd8a0867b4b3140038d204e72
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index ee8579128317..2d26a16dc772 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   buildNpmPackage,
-  fetchpatch2,
   fetchFromGitHub,
   stdenv,
   babel,
@@ -84,6 +83,8 @@ buildPythonPackage {
     watchfiles
   ];
 
+  pythonRelaxDeps = [ "simplejson" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fava" ];
