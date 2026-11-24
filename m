From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wand: use finalAttrs
Date: Tue, 24 Nov 2026 18:56:17 +0000
Message-ID: <592678.patch.84b71456bc27@nixpkgs.nixlore.dev>
In-Reply-To: <592678@nixpkgs.nixlore.dev>
References: <592678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592678/commits/84b71456bc278b80dd217faceba4dcbccff226f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wand/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index 1634d454b461..ac352ed8698b 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wand";
   version = "0.7.3";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "emcconville";
     repo = "wand";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Ckoa1d9Nh5tSQVmrcCkI/Xn/dEYaj/6gyMPnmO/Joao=";
   };
 
@@ -40,10 +40,10 @@ buildPythonPackage rec {
   passthru.imagemagick = imagemagickBig;
 
   meta = {
-    changelog = "https://docs.wand-py.org/en/${version}/changes.html";
+    changelog = "https://docs.wand-py.org/en/${finalAttrs.version}/changes.html";
     description = "Ctypes-based simple MagickWand API binding for Python";
     homepage = "http://wand-py.org/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
