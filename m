From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.logs: small cleaning
Date: Mon, 24 Nov 2025 21:55:34 +0000
Message-ID: <464710.patch.66d99d6ded2d@nixpkgs.nixlore.dev>
In-Reply-To: <464710@nixpkgs.nixlore.dev>
References: <464710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464710/commits/66d99d6ded2daff76b0c250d9644a4a83da18e78
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/logs/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
index 7d2a0f844ec8..0f80db5c04e0 100644
--- a/pkgs/development/ocaml-modules/logs/default.nix
+++ b/pkgs/development/ocaml-modules/logs/default.nix
@@ -69,17 +69,15 @@ buildTopkgPackage {
     inherit (param) sha512;
   };
 
-  buildInputs = [ topkg ] ++ optional_buildInputs;
-
-  strictDeps = true;
+  buildInputs = optional_buildInputs;
 
   buildPhase = "${topkg.run} build ${lib.escapeShellArgs enable_flags}";
 
-  meta = with lib; {
+  meta = {
     description = "Logging infrastructure for OCaml";
     homepage = webpage;
     inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.sternenseemann ];
-    license = licenses.isc;
+    maintainers = with lib.maintainers; [ sternenseemann ];
+    license = lib.licenses.isc;
   };
 }
