From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Wed, 24 Jun 2026 16:16:02 +0000
Message-ID: <534687.rc3468603818@nixpkgs.nixlore.dev>
In-Reply-To: <534687.patch.4d894682215c@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev> <534687.patch.4d894682215c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#discussion_r3468603818
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -121,6 +122,10 @@ let
>      gmp = nativePlatforms;
>      boehmgc = nativePlatforms;
>      hello = nativePlatforms;
> +    tree-sitter.builtGrammars = mapAttrs (_: _: nativePlatforms) (
> +      filterAttrs (_: grammar: !(grammar.meta.broken or false))

You don't need to filter broken grammars, as Hydra already filters broken packages.
