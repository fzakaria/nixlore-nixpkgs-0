From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter-parsers: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:07:59 +0000
Message-ID: <524049.rc3299071355@nixpkgs.nixlore.dev>
In-Reply-To: <524049.patch.8ee15adfece7@nixpkgs.nixlore.dev>
References: <524049@nixpkgs.nixlore.dev> <524049.patch.8ee15adfece7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524049#discussion_r3299071355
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

This doesn't build (e.g., `tree-sitter-grammars.tree-sitter-markdown`). It looks like there's a `toString` missing on `CFLAGS` and `CXXFLAGS`, but I'm not 100% sure that's the correct fix (I know nothing about structured attrs).
