From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Fri, 12 Sep 2025 07:09:30 +0000
Message-ID: <442281.c3284045802@nixpkgs.nixlore.dev>
In-Reply-To: <442281@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#issuecomment-3284045802
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this breaks the build of some grammars, as their tree-sitter.json doesn't honor the tree-sitter.json config schema. For example, here's how `tlaplus` fails:

```console
$ nix-build -A python3.pkgs.tree-sitter-grammars --keep-going
...
       > E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
       > E       grammars.0.name
       > E         String should match pattern '^[a-z0-9_]+$' [type=string_pattern_mismatch, input_value='@tlaplus/tlaplus', input_type=str]
       > E           For further information visit https://errors.pydantic.dev/2.11/v/string_pattern_mismatch
...
error: build of '/nix/store/85016lgz7gdj5iibk8jgz7hjzqkrn73b-python3.13-python-tree-sitter-janet-simple-0.25.6.drv', '/nix/store/fczfiqcr3zk2jq6h79f571rfmvl5a06j-python3.13-python-tree-sitter-netlinx-0.25.6.drv', '/nix/store/hrdq8ngvfqhgcb7wfsiaprc2n69aw2j5-python3.13-python-tree-sitter-ocaml-interface-0.25.6.drv', '/nix/store/k00j336a7cgzvj1db601dc17qx12x475-python3.13-python-tree-sitter-php-0.25.6.drv', '/nix/store/k2572xjhskls0daal2ykr6rrvpdlizb4-python3.13-python-tree-sitter-c-sharp-0.25.6.drv', '/nix/store/rq9x34q2lnha1612vlp1axwyygd1p45r-python3.13-python-tree-sitter-ocaml-0.25.6.drv', '/nix/store/s9sd4ym8scpad1p5paf76kw7h292clls-python3.13-python-tree-sitter-embedded-template-0.25.6.drv', '/nix/store/v1r6bszd9a3di4n15kdigcygg4ngpl0d-python3.13-python-tree-sitter-ql-dbscheme-0.25.6.drv', '/nix/store/ylgpf6dnwnn7saw0dkg0g86lpy65jsaf-python3.13-python-tree-sitter-tlaplus-0.25.6.drv' failed
```
