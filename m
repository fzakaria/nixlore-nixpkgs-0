From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coq-lsp: include `pet-server` and wrap all binaries
Date: Fri, 17 Jul 2026 09:55:34 +0000
Message-ID: <542897.patch.074f3053d13f@nixpkgs.nixlore.dev>
In-Reply-To: <542897@nixpkgs.nixlore.dev>
References: <542897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542897/commits/074f3053d13f6b2f6ce650de9b6e9af78fcd3e0d
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `lwt` and `logs` to `propagatedBuildInputs` makes the build emit
the `pet-server` binary, too.

All binaries are now wrapped to have `OCAMLPATH` available.

`-p ${pname}` removed as it has no effect.
---
 pkgs/development/coq-modules/coq-lsp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
index 560cf0e74a62..b1c4a2105c17 100644
--- a/pkgs/development/coq-modules/coq-lsp/default.nix
+++ b/pkgs/development/coq-modules/coq-lsp/default.nix
@@ -65,13 +65,17 @@
 
   installPhase = ''
     runHook preInstall
-    dune install -p ${pname} --prefix=$out --libdir $OCAMLFIND_DESTDIR
-    wrapProgram $out/bin/coq-lsp --prefix OCAMLPATH : $OCAMLFIND_DESTDIR --prefix OCAMLPATH : $OCAMLPATH
+    dune install --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" --prefix OCAMLPATH : $OCAMLFIND_DESTDIR --prefix OCAMLPATH : $OCAMLPATH
+    done
     runHook postInstall
   '';
 
   propagatedBuildInputs = with coq.ocamlPackages; [
     dune-build-info
+    logs
+    lwt
     menhir
     result
     uri
