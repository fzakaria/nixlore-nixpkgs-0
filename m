From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rocqPackages.fourcolor: use mkRocqDerivation
Date: Thu, 20 Aug 2026 12:22:57 +0000
Message-ID: <554683.patch.294fffafd648@nixpkgs.nixlore.dev>
In-Reply-To: <554683@nixpkgs.nixlore.dev>
References: <554683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554683/commits/294fffafd6485d03575c63840b109ddf91250bcd
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/fourcolor/default.nix        | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocq-modules/fourcolor/default.nix b/pkgs/development/rocq-modules/fourcolor/default.nix
index 198c7d4bac42..8fb36a4094ce 100644
--- a/pkgs/development/rocq-modules/fourcolor/default.nix
+++ b/pkgs/development/rocq-modules/fourcolor/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  mkCoqDerivation,
+  mkRocqDerivation,
   coq,
   mathcomp,
   version ? null,
 }:
 
-mkCoqDerivation {
+mkRocqDerivation {
   pname = "fourcolor";
   owner = "math-comp";
 
@@ -37,16 +37,18 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (isGe "8.20") (isGe "2.5") "1.4.3")
-        (case (isGe "8.20") (range "2.4" "2.5") "1.4.2")
-        (case (isGe "8.16") (range "2.0" "2.4") "1.4.1")
-        (case (isGe "8.16") "2.0.0" "1.3.0")
-        (case (isGe "8.11") (range "1.12" "1.19") "1.2.5")
-        (case (isGe "8.11") (range "1.11" "1.14") "1.2.4")
-        (case (isLe "8.13") (lib.pred.inter (isGe "1.11.0") (isLt "1.13")) "1.2.3")
+        (case (range "8.20" "9.3") (isGe "2.5") "1.4.3")
+        (case (range "8.20" "9.1") (range "2.4" "2.5") "1.4.2")
+        (case (range "8.16" "9.0") (range "2.0" "2.4") "1.4.1")
+        (case (range "8.16" "8.17") "2.0.0" "1.3.0")
+        (case (range "8.11" "8.16") (range "1.12" "1.19") "1.2.5")
+        (case (range "8.11" "8.15") (range "1.11" "1.14") "1.2.4")
+        (case (range "8.10" "8.13") (lib.pred.inter (isGe "1.11.0") (isLt "1.13")) "1.2.3")
       ]
       null;
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "1.4.3" v;
+
   propagatedBuildInputs = [
     mathcomp.boot
     mathcomp.finite-group
