From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: 1.1.5 -> 1.1.7
Date: Tue, 26 May 2026 22:00:29 +0000
Message-ID: <452596.c4549368667@nixpkgs.nixlore.dev>
In-Reply-To: <452596@nixpkgs.nixlore.dev>
References: <452596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452596#issuecomment-4549368667
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, too bad this doesn't show up in the nixpkgs-review output.  Sorry about the noise.

The version constraint in the upstream [opam file](https://github.com/LexiFi/gen_js_api/blob/v1.1.7/gen_js_api.opam) is still ocaml>=4.13, but clearly something is broken.  Here is the error I get building `ocaml-ng.ocamlPackages_4_13.vdom` at the tip of this PR:

```
File "ppx-lib/gen_js_api_ppx.ml", line 969, characters 51-110:
969 |   Str.value Nonrecursive [ Vb.mk ~value_constraint:(Pvc_constraint { locally_abstract_univars = []; typ = ty}) (Pat.var (mknoloc s)) body ]
                                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: The function applied to this argument has type
         ?loc:Ppxlib_ast__Ast_helper_lite.loc ->
         ?attrs:Ppxlib_ast__Ast_helper_lite.attrs ->
         Astlib__Ast_414.Parsetree.value_binding
This argument cannot be applied with label ~value_constraint
```
