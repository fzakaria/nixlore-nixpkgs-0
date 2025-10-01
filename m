From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-classic: add (eventual) deprecation and removal
Date: Wed, 01 Oct 2025 23:48:42 +0000
Message-ID: <447790.rc2396278757@nixpkgs.nixlore.dev>
In-Reply-To: <447790.patch.93627b2595ca@nixpkgs.nixlore.dev>
References: <447790@nixpkgs.nixlore.dev> <447790.patch.93627b2595ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447790#discussion_r2396278757
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1857,6 +1857,16 @@ mapAliases {
> [...]
> +      if lib.oldestSupportedReleaseIsAtLeast 2605 then
> +        throw "nixfmt-classic has been removed as it is deprecated and unmaintained."
> +      else if lib.oldestSupportedReleaseIsAtLeast 2511 then
> +        lib.warnOnInstantiate "nixfmt-classic is deprecated and unmaintained. We recommend switching to nixfmt."
> +      else
> +        lib.id
> +    )
> +      haskellPackages.nixfmt.bin;

I wonder if we should be doing the deprecation _(i.e. step 2)_ at the underlying [`haskellPackages.nixfmt`](https://github.com/NixOS/nixpkgs/blob/e9f00bd893984bc8ce46c895c3bf7cac95331127/pkgs/development/haskell-modules/hackage-packages.nix#L479594) package? Since the top-level `nixfmt-classic` is _already_ just an alias for it...

I can't see if/how/where the `haskellPackages` set handles aliases and deprecation, though... Nothing obvious in [the entrypoint](https://github.com/NixOS/nixpkgs/blob/e9f00bd893984bc8ce46c895c3bf7cac95331127/pkgs/development/haskell-modules/default.nix). Maybe @NixOS/haskell will know?

Whatever we do should be gated behind `config.allowAliases`, of course.
