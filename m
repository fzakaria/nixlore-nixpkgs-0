From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-classic: add (eventual) deprecation and removal
Date: Thu, 02 Oct 2025 20:42:50 +0000
Message-ID: <447790.rc2400015830@nixpkgs.nixlore.dev>
In-Reply-To: <447790.rc2396278757@nixpkgs.nixlore.dev>
References: <447790@nixpkgs.nixlore.dev> <447790.rc2396278757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447790#discussion_r2400015830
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

I spoke to @wolfgangwalther async:

> haskell packages are auto-generated. You can't add aliases. You can only do this at the source once https://github.com/NixOS/nixpkgs/pull/441204 is done, by removing the package from haskellPackages. For now you need to alias it on the top-level only.

So **I believe the correct thing to do is merge this as-is**, then move the deprecation into the `haskellPackages` scope if/when that package-set adds support for deprecating specific packages.

Naïvely, we could add an overlay to the end of haskellPackages's [extensions stack](https://github.com/NixOS/nixpkgs/blob/e9f00bd893984bc8ce46c895c3bf7cac95331127/pkgs/development/haskell-modules/default.nix#L49-L61), and have that overlay implement the deprecations:

```nix
(final: prev: lib.optionalAttrs final.config.allowAliases {
  nixfmt =
    (
      if lib.oldestSupportedReleaseIsAtLeast 2605 then
        throw "haskellPackages.nixfmt has been removed as it is deprecated and unmaintained."
      else if lib.oldestSupportedReleaseIsAtLeast 2511 then
        lib.warnOnInstantiate "haskellPackages.nixfmt is deprecated and unmaintained. We recommend switching to nixfmt."
      else
        lib.id
    )
      prev.nixfmt;
})
```

However, this means that the package will still be present _without_ any deprecation when `allowAliases = false`, which is unusual. That's because the package is automatically generated from hackage, so we can't move its base definition to a conditional extension.
