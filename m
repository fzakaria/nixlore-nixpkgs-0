From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.mathcomp-zify: 1.6.0+2.3+8.18 -> 1.7.0+2.4+9.0
Date: Fri, 28 Aug 2026 06:42:41 +0000
Message-ID: <557263.patch.80260c288ee4@nixpkgs.nixlore.dev>
In-Reply-To: <557263@nixpkgs.nixlore.dev>
References: <557263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557263/commits/80260c288ee4e7eba6dc4e9021d02b6a65c399ef
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/mathcomp-zify/default.nix     | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-zify/default.nix b/pkgs/development/rocq-modules/mathcomp-zify/default.nix
index 06b9ec660bea..21789eefc971 100644
--- a/pkgs/development/rocq-modules/mathcomp-zify/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-zify/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   mathcomp-boot,
   mathcomp-fingroup,
   mathcomp-algebra,
@@ -9,9 +9,9 @@
   version ? null,
 }:
 
-mkCoqDerivation {
+mkRocqDerivation {
   namePrefix = [
-    "coq"
+    "rocq"
     "mathcomp"
   ];
   pname = "zify";
@@ -21,9 +21,9 @@ mkCoqDerivation {
 
   defaultVersion =
     let
-      case = coq: mc: out: {
+      case = rocq: mc: out: {
         cases = [
-          coq
+          rocq
           mc
         ];
         inherit out;
@@ -31,8 +31,9 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch
-      [ coq.coq-version mathcomp-algebra.version ]
+      [ rocq-core.rocq-version mathcomp-algebra.version ]
       [
+        (case (range "9.0" "9.3") (range "2.4.0" "2.6.0") "1.7.0+2.4+9.0")
         (case (range "8.18" "9.1") (range "2.3.0" "2.5.0") "1.6.0+2.3+8.18")
         (case (range "8.16" "9.1") (range "2.0.0" "2.5.0") "1.5.0+2.0+8.16")
         (case (range "8.13" "8.20") (range "1.12" "1.19.0") "1.3.0+1.12+8.13")
@@ -45,6 +46,7 @@ mkCoqDerivation {
   release."1.3.0+1.12+8.13".hash = "sha256-ebfY8HatP4te44M6o84DSLpDCkMu4IroPCy+HqzOnTE=";
   release."1.5.0+2.0+8.16".hash = "sha256-boBYGvXdGFc6aPnjgSZYSoW4kmN5khtNrSV3DUv9DqM=";
   release."1.6.0+2.3+8.18".hash = "sha256-rI5ZWtgO0a2sxCVChTdASxWxhgYEbM4OhC0dnSMRzZ8=";
+  release."1.7.0+2.4+9.0".hash = "sha256-2dEIx/c0zLagT9jW1aDE/87ztg51HrY1wP7ioQYpUTQ=";
 
   propagatedBuildInputs = [
     mathcomp-boot
@@ -53,6 +55,8 @@ mkCoqDerivation {
     stdlib
   ];
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "1.6.0+2.3+8.18" v;
+
   meta = {
     description = "Micromega tactics for Mathematical Components";
     maintainers = with lib.maintainers; [ cohencyril ];
