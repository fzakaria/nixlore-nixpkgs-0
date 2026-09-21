From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Mon, 21 Sep 2026 11:52:43 +0000
Message-ID: <535238.rc4061840175@nixpkgs.nixlore.dev>
In-Reply-To: <535238.rc4057609844@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev> <535238.rc4057609844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#discussion_r4061840175
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
> @@ -4,6 +4,7 @@
>    cppo,
>    stdlib-shims,
>    ppx_yojson_conv_lib,
> +  yojson_2,

see a few lines below

if you build `ocaml-ng.ocamlPackages_4_12.lsp` with `ppx_yojson_conv_lib` on yojson 3:

```
    File "lsp/src/import.ml", line 137, characters 6-17:
    137 |     | `Tuple args -> Tuple (List.map args ~f:to_dyn)
    Error: This pattern matches values of type [? `Tuple of 'a ]
           but a pattern was expected which matches values of type t
           The second variant type does not allow tag(s) `Tuple
```

unless we want to drop support for older ocaml versions yocaml_2 needs to be used
