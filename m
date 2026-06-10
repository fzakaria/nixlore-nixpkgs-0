From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.manuel: remove unneeded patch and dependency
Date: Wed, 10 Jun 2026 19:27:08 +0000
Message-ID: <530486.patch.06cc3b00504d@nixpkgs.nixlore.dev>
In-Reply-To: <530486@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486/commits/06cc3b00504df267452bdfa9769a407064a9a8b5
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/manuel/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index 922257047ec9..45b4f6aa2f51 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -2,10 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
-  python,
   setuptools,
-  six,
   zope-testing,
 }:
 
@@ -21,20 +18,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XWMSDej6bZJ3gLaa4oqj6dFmmxCvPTJ4Xz+6EaW+iFo=";
   };
 
-  patches = lib.optionals (lib.versionAtLeast python.version "3.11") [
-    # https://github.com/benji-york/manuel/pull/32
-    # Applying conditionally until upstream arrives at some general solution.
-    (fetchpatch {
-      name = "TextTestResult-python311.patch";
-      url = "https://github.com/benji-york/manuel/commit/d9f12d03e39bb76e4bb3ba43ad51af6d3e9d45c0.diff";
-      hash = "sha256-k0vBtxEixoI1INiKtc7Js3Ai00iGAcCvCFI1ZIBRPvQ=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
-  dependencies = [ six ];
-
   nativeCheckInputs = [ zope-testing ];
 
   meta = {
