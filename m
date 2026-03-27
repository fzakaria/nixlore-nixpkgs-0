From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mutatormath: use finalAttrs
Date: Fri, 27 Mar 2026 22:00:21 +0000
Message-ID: <504235.patch.c21eef3a3221@nixpkgs.nixlore.dev>
In-Reply-To: <504235@nixpkgs.nixlore.dev>
References: <504235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504235/commits/c21eef3a32210c97e9c184b2ec63a4deb7ea1cfe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mutatormath/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mutatormath/default.nix b/pkgs/development/python-modules/mutatormath/default.nix
index 521951e2f1f2..fd141dcda203 100644
--- a/pkgs/development/python-modules/mutatormath/default.nix
+++ b/pkgs/development/python-modules/mutatormath/default.nix
@@ -8,14 +8,14 @@
   unicodedata2,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mutatormath";
   version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "MutatorMath";
-    inherit version;
+    inherit (finalAttrs) version;
     sha256 = "0r1qq45np49x14zz1zwkaayqrn7m8dn2jlipjldg2ihnmpzw29w1";
     extension = "zip";
   };
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
