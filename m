From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.mathcomp-word: use mkRocqDerivation
Date: Mon, 07 Dec 2026 12:46:47 +0000
Message-ID: <598751.patch.83314f194eb1@nixpkgs.nixlore.dev>
In-Reply-To: <598751@nixpkgs.nixlore.dev>
References: <598751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598751/commits/83314f194eb1e7a4937b8017a62159734556e851
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/rocq-modules/mathcomp-word/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-word/default.nix b/pkgs/development/rocq-modules/mathcomp-word/default.nix
index 2cac066398bf..56a80acd4b16 100644
--- a/pkgs/development/rocq-modules/mathcomp-word/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-word/default.nix
@@ -1,7 +1,7 @@
 {
   fetchurl,
-  coq,
-  mkCoqDerivation,
+  rocq-core,
+  mkRocqDerivation,
   mathcomp,
   stdlib,
   lib,
@@ -38,12 +38,14 @@ let
       fetchTarball { url = "${prefix}archive/refs/heads/${rev}.tar.gz"; };
 in
 
-mkCoqDerivation {
+mkRocqDerivation {
   inherit namePrefix pname fetcher;
   owner = "jasmin-lang";
   repo = "coqword";
   useDune = true;
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "4" v;
+
   releaseRev = v: "v${v}";
 
   release."3.5".hash = "sha256-ur6XGhTUQ1XdcyC6RERYaTwyzL58mWwdihY/yemjfQg=";
@@ -71,7 +73,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch
-      [ coq.coq-version mathcomp.version ]
+      [ rocq-core.rocq-version mathcomp.version ]
       [
         (case (range "8.16" "9.3") (isGe "2.0") "3.5")
         (case (range "8.12" "8.20") (range "1.12" "1.19") "2.4")
