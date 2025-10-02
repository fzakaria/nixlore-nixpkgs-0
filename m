From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-classic: add (eventual) deprecation and removal
Date: Thu, 02 Oct 2025 15:12:06 +0000
Message-ID: <447790.rc2399179907@nixpkgs.nixlore.dev>
In-Reply-To: <447790.rc2396278757@nixpkgs.nixlore.dev>
References: <447790@nixpkgs.nixlore.dev> <447790.rc2396278757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447790#discussion_r2399179907
X-GitHub-Login: sternenseemann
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

Needs to be implemented manually, you can grep for `allowAliases`. Note that package removal is currently not possible (in a sensible way), but will probably be implemented sometime this autumn (cc @wolfgangwalther).
