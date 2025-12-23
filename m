From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 23 Dec 2025 13:09:27 +0000
Message-ID: <452275.rc2643143807@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2642968285@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2642968285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2643143807
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -242,24 +764,96 @@
>      hash = "sha256-C3pPBgm68mmaPmstyIpIvvDHsx29yZ0ZX/QoUqwjb+0=";
>    };
>  
> +  gotmpl = {
> +    version = "0-unstable-2022-07-19";
> +    url = "github:dannylongeuay/tree-sitter-go-template/395a33e08e69f4155156f0b90138a6c86764c979";

Good catch, in the current helix's `langauges.toml` from `master` it's using the new forko `ngalaiko/tree-sitter-go-template` but in the latest released version they are using the old one `dannylongeuay/tree-sitter-go-template`. Considering that I'm overriding `url` for each grammar I may keep only the current one since the `url` will be overridden anyway.
But I'm not sure how to manage cases like this where also the names are different, from helix's perspective the grammar is called `gotmpl` while it's `go-template` in nixpkgs. I may use the overlay for adding an alias, will try.
