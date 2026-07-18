From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.i3-py: use finalAttrs and hash attribute
Date: Sat, 18 Jul 2026 09:32:30 +0000
Message-ID: <543172.patch.a731817eef50@nixpkgs.nixlore.dev>
In-Reply-To: <543172@nixpkgs.nixlore.dev>
References: <543172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543172/commits/a731817eef500111f87fb92fe8ee52bf269c7dbb
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3-py/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/i3-py/default.nix b/pkgs/development/python-modules/i3-py/default.nix
index d99fed832d2c..a31c11a2e478 100644
--- a/pkgs/development/python-modules/i3-py/default.nix
+++ b/pkgs/development/python-modules/i3-py/default.nix
@@ -5,25 +5,25 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "0.6.4";
   pyproject = true;
   pname = "i3-py";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1sgl438jrb4cdyl7hbc3ymwsf7y3zy09g1gh7ynilxpllp37jc8y";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-HjF5xqX0dhqtP/CFl4D/wx+nefWDLXiob4ysLNEg9Ok=";
   };
 
+  build-system = [ setuptools ];
+
   # no tests in tarball
   doCheck = false;
 
-  build-system = [ setuptools ];
-
   meta = {
     description = "Tools for i3 users and developers";
     homepage = "https://github.com/ziberna/i3-py";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
   };
-}
+})
