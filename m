From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter-parsers: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:08:38 +0000
Message-ID: <524049.rc3299073334@nixpkgs.nixlore.dev>
In-Reply-To: <524049.rc3299071355@nixpkgs.nixlore.dev>
References: <524049@nixpkgs.nixlore.dev> <524049.rc3299071355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524049#discussion_r3299073334
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
> @@ -30,14 +30,16 @@ stdenv.mkDerivation (
> [...]
> +        "-Isrc"
> +        "-O2"
> +      ];
> +      CXXFLAGS = [
> +        "-Isrc"
> +        "-O2"
> +      ];
> +    };

```txt
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'tree-sitter-markdown-0.5.3'
         whose name attribute is located at .../nixpkgs/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'CFLAGS' of derivation 'tree-sitter-markdown-0.5.3'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `CFLAGS` attribute is of type list.
```
