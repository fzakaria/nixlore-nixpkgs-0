From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm: clean-up
Date: Tue, 11 Aug 2026 08:56:42 +0000
Message-ID: <550135.rc3756543421@nixpkgs.nixlore.dev>
In-Reply-To: <550135.rc3737592893@nixpkgs.nixlore.dev>
References: <550135@nixpkgs.nixlore.dev> <550135.rc3737592893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550135#discussion_r3756543421
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
> @@ -1,12 +1,10 @@
> [...]
> -  stdenv,
>    fetchFromGitHub,
>    menhir,
> -  odoc,
>    buildDunePackage,
>  }:
> -buildDunePackage rec {
> +buildDunePackage (self: {

> To the best of my knowledge, naming fixed points self is also an established practice.

Sure (i also sometime use `self` in my own repos) but here in nixpkgs `self` is mostly for overlays and scopes

using `finalAttrs` to name the single argument fixed point for builders implemented with `extendMkDerivation` is established treewide pattern with only one exception introduced in https://github.com/NixOS/nixpkgs/pull/550099

IMHO we should follow existing widely adopted and agreed upon naming conventions so new comers dont get confused

search result:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs++path%3A%2F%5Epkgs%5C%2F%2F+%22%28self%3A+%7B%22+NOT+makeScope+NOT+newScope+NOT+%22fix+%28self%3A+%7B%22&type=code
