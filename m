From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.flocq: master no longer requires coq compat binaries
Date: Thu, 24 Sep 2026 12:39:32 +0000
Message-ID: <566496.patch.c9363b667d28@nixpkgs.nixlore.dev>
In-Reply-To: <566496@nixpkgs.nixlore.dev>
References: <566496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566496/commits/c9363b667d288b450e76b9f67c8d62af7f5e4a8c
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/flocq/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/flocq/default.nix b/pkgs/development/rocq-modules/flocq/default.nix
index 601c8ae24898..1d4b85a38b90 100644
--- a/pkgs/development/rocq-modules/flocq/default.nix
+++ b/pkgs/development/rocq-modules/flocq/default.nix
@@ -2,14 +2,14 @@
   lib,
   bash,
   autoconf,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   stdlib,
   version ? null,
 }:
 
 let
-  derivation = mkCoqDerivation {
+  derivation = mkRocqDerivation {
     pname = "flocq";
     owner = "flocq";
     domain = "gitlab.inria.fr";
@@ -19,7 +19,7 @@ let
         case = case: out: { inherit case out; };
       in
       with lib.versions;
-      lib.switch coq.coq-version [
+      lib.switch rocq-core.rocq-version [
         (case (range "8.15" "9.3") "4.2.2")
         (case (range "8.15" "9.1") "4.2.1")
         (case (range "8.14" "8.20") "4.2.0")
@@ -51,8 +51,10 @@ let
 
     propagatedBuildInputs = [ stdlib ];
 
+    useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "4.2.2" v;
+
     meta = {
-      description = "Floating-point formalization for the Coq system";
+      description = "Floating-point formalization for the Rocq system";
       license = lib.licenses.lgpl3;
       maintainers = with lib.maintainers; [ jwiegley ];
     };
@@ -61,7 +63,7 @@ let
     o:
     lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGe "4.2.2" o.version))
       {
-        nativeBuildInputs = o.nativeBuildInputs ++ [ coq.ocamlPackages.ocaml ];
+        nativeBuildInputs = o.nativeBuildInputs ++ [ rocq-core.ocamlPackages.ocaml ];
       }
   );
 in
