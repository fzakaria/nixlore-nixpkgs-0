From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocqPackages.unicoq: now compiles with dune
Date: Wed, 18 Nov 2026 14:56:01 +0000
Message-ID: <589945.patch.fa0267df2acc@nixpkgs.nixlore.dev>
In-Reply-To: <589945@nixpkgs.nixlore.dev>
References: <589945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589945/commits/fa0267df2acce70a0718626255f5281715196d17
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/unicoq/default.nix            | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocq-modules/unicoq/default.nix b/pkgs/development/rocq-modules/unicoq/default.nix
index 8f8af5583689..7e724cfefef8 100644
--- a/pkgs/development/rocq-modules/unicoq/default.nix
+++ b/pkgs/development/rocq-modules/unicoq/default.nix
@@ -5,10 +5,11 @@
   version ? null,
 }:
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "unicoq";
   owner = "unicoq";
   inherit version;
+  opam-name = "coq-unicoq";
   defaultVersion =
     let
       case = case: out: { inherit case out; };
@@ -29,7 +30,14 @@ mkCoqDerivation {
     description = "Enhanced unification algorithm for Coq";
     license = lib.licenses.mit;
   };
-  preBuild = ''
-    coq_makefile -f _CoqProject -o Makefile
-  '';
-}
+  useDuneifVersion = v: v != null && (v == "dev" || lib.versions.isGt "1.6-9.1" v);
+}).overrideAttrs
+  (
+    o:
+    lib.optionalAttrs (o.version != null && o.version != "dev" && lib.versions.isLe "1.6-9.1" o.version)
+      {
+        preBuild = ''
+          coq_makefile -f _CoqProject -o Makefile
+        '';
+      }
+  )
