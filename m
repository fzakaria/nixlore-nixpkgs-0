From: "Nadja Yang" <nadja@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.janeStreet: document the js_of_ocaml 5.9.1 pin
Date: Tue, 21 Jul 2026 04:46:48 +0000
Message-ID: <544069.patch.352bbdf4fca8@nixpkgs.nixlore.dev>
In-Reply-To: <544069@nixpkgs.nixlore.dev>
References: <544069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544069/commits/352bbdf4fca8bd53d01735a3c7d83d4063d144ec
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.17 scope pins js_of_ocaml-compiler to 5.9.1
(https://github.com/NixOS/nixpkgs/pull/381102, commit
814ecdf1a43cf3b88a0a934c9af31c2b8d24bbc4) without recording why,
inviting bump attempts that cannot succeed. State the constraints at
the pin. virtual_dom and bonsai v0.17.0 declare
js_of_ocaml >= 5.1.1 & < 5.7.0, and 5.9.1 is the last release before
6.x:
https://github.com/janestreet/virtual_dom/blob/e2c80cea41db6484825b5d4b487a042ef058d591/virtual_dom.opam#L24-L25
https://github.com/janestreet/bonsai/blob/e929674585a67818734b06e12ea328872d185970/bonsai.opam#L57-L58
https://github.com/ocsigen/js_of_ocaml/blob/02ac3ba6a21f6f58b0a4c69b799ac6f43023d674/CHANGES.md#L362-L396
js_of_ocaml-compiler 5.9.1 declares ocaml < 5.4:
https://github.com/ocsigen/js_of_ocaml/blob/a02342914f3221a298730d61537cc0d939ccb6e0/js_of_ocaml-compiler.opam#L16
and its ppx_optcomp_light still matches the single-argument
Pexp_function:
https://github.com/ocsigen/js_of_ocaml/blob/a02342914f3221a298730d61537cc0d939ccb6e0/compiler/ppx/ppx_optcomp_light.ml#L212-L214
which ppxlib 0.36.0 (2025-03-03) retired by bumping its AST to the
OCaml 5.2 form:
https://github.com/ocaml-ppx/ppxlib/blob/f1667f502e197275b873175406f181c86954795e/CHANGES.md#L1-L7
Within nixpkgs, sets with OCaml >= 5.3 carry ppxlib >= 0.36, so the
js_of_ocaml part of this scope builds only on OCaml <= 5.2 sets
(ppxlib 0.34) - see the virtual_dom and async_js broken markers.

Assisted-by: Claude Code (Claude Fable 5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 8464e6ed2c5d..2d1c77656c59 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -9,6 +9,12 @@
 }:
 
 let
+  # Jane Street 0.17 targets the js_of_ocaml 5.x API (virtual_dom and
+  # bonsai v0.17.0 declare js_of_ocaml >= 5.1.1 & < 5.7.0); 5.9.1 is the
+  # last release before 6.x. It declares ocaml < 5.4 and its ppx breaks
+  # with ppxlib >= 0.36 (three-argument Pexp_function), so this part of
+  # the scope only builds on package sets whose ppxlib is older, i.e.
+  # OCaml <= 5.2 (see the virtual_dom and async_js broken markers).
   js_of_ocaml-compiler = self.js_of_ocaml-compiler.override { version = "5.9.1"; };
   js_of_ocaml = self.js_of_ocaml.override { inherit js_of_ocaml-compiler; };
   gen_js_api = self.gen_js_api.override {
