From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Mon, 20 Oct 2025 14:26:11 +0000
Message-ID: <449896.rc2445184575@nixpkgs.nixlore.dev>
In-Reply-To: <449896.rc2422367926@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.rc2422367926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2445184575
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6,7 +6,13 @@
> [...]
> -self: super: with self; {
> +self: super:
> +with self;
> +
> +# Import packages from by-name structure
> +(import ./by-name-overlay.nix ../development/python-modules/by-name self super)
> +
> +// {

> Do we strictly need to do one before the other, though?

If we merge this without a CI check, it's unclear who (if anybody) would actually implement CI, as well as when (if even) it would happen. And until that, this would likely cause many `by-name` check violations, which have to be fixed manually (if they even get noticed), going against [automation over process and toil](https://nixos.org/values/#community-values-automation), as well as creating a disparity between different `by-name` structures, meaning tools can't rely on it, which goes against parts of the [stable evolution](https://nixos.org/values/#community-values-stability) value.

> Also note that we already have IIRC `tclPackages` which uses by-name without support in nixpkgs-vet for it.

Not really comparable because it contains only a few dozen packages and only gets an update ~once a month.
