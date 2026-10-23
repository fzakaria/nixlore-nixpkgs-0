From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.equations: no longer depends on coq
Date: Fri, 23 Oct 2026 14:00:51 +0000
Message-ID: <577884.patch.a843b99717f1@nixpkgs.nixlore.dev>
In-Reply-To: <577884@nixpkgs.nixlore.dev>
References: <577884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577884/commits/a843b99717f17d0cf873a1d500bcc4d4c20f39ab
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/equations/default.nix         | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocq-modules/equations/default.nix b/pkgs/development/rocq-modules/equations/default.nix
index 81eb113a9e3c..3b8720aa82d6 100644
--- a/pkgs/development/rocq-modules/equations/default.nix
+++ b/pkgs/development/rocq-modules/equations/default.nix
@@ -1,22 +1,22 @@
 {
   lib,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   stdlib,
   version ? null,
 }:
 
-(mkCoqDerivation {
+(mkRocqDerivation {
   pname = "equations";
-  owner = "mattam82";
-  repo = "Coq-Equations";
+  owner = "rocq-prover";
+  repo = "equations";
   opam-name = "rocq-equations";
   inherit version;
   defaultVersion =
     let
       case = case: out: { inherit case out; };
     in
-    lib.switch coq.coq-version [
+    lib.switch rocq-core.rocq-version [
       (case "9.3" "1.3.2+9.3")
       (case "9.2" "1.3.2+9.2")
       (case "9.1" "1.3.1+9.1")
@@ -96,6 +96,8 @@
 
   propagatedBuildInputs = [ stdlib ];
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "1.3.2+9.2" v;
+
   meta = {
     homepage = "https://mattam82.github.io/Coq-Equations/";
     description = "Plugin for Coq to add dependent pattern-matching";
@@ -106,12 +108,12 @@
     o:
     if o.version != null && o.version != "dev" && !(lib.versionAtLeast o.version "1.3.1+9.0") then
       {
-        preBuild = "coq_makefile -f _CoqProject -o Makefile${
+        preBuild = "rocq makefile -f _CoqProject -o Makefile${
           lib.optionalString (lib.versionAtLeast o.version "1.2.1" || o.version == "dev") ".coq"
         }";
       }
     else
       {
-        propagatedBuildInputs = o.propagatedBuildInputs ++ [ coq.ocamlPackages.ppx_optcomp ];
+        propagatedBuildInputs = o.propagatedBuildInputs ++ [ rocq-core.ocamlPackages.ppx_optcomp ];
       }
   )
