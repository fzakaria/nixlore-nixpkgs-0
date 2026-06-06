From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.whichcraft: use finalAttrs
Date: Sat, 06 Jun 2026 17:27:08 +0000
Message-ID: <528879.patch.d332e23d908b@nixpkgs.nixlore.dev>
In-Reply-To: <528879@nixpkgs.nixlore.dev>
References: <528879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528879/commits/d332e23d908bfe6477082dc2dc92dad9ede5f4f1
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whichcraft/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/whichcraft/default.nix b/pkgs/development/python-modules/whichcraft/default.nix
index b237513ef0f5..a8e78bc8ab45 100644
--- a/pkgs/development/python-modules/whichcraft/default.nix
+++ b/pkgs/development/python-modules/whichcraft/default.nix
@@ -6,13 +6,13 @@
   glibcLocales,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "whichcraft";
   version = "0.6.1";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     sha256 = "11yfkzyplizdgndy34vyd5qlmr1n5mxis3a3svxmx8fnccdvknxc";
   };
 
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     description = "Cross-platform cross-python shutil.which functionality";
     license = lib.licenses.bsd3;
   };
-}
+})
