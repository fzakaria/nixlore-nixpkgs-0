From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Sat, 06 Jun 2026 09:00:38 +0000
Message-ID: <527155.c4638042845@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4638042845
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghpzin on Matrix figured it out:

> That is some non-deterministic git packfile thing pulled in one of the crates (https://github.com/rustdesk-org/wezterm.git)
> Seems to be only in older nix versions / lix:
> `/nix/store/*-cargo-deps-vendor-staging/git/80174f8009f41565f0fa8c66dab90d4f9211ae16/.git/modules/harfbuzz/harfbuzz/objects/pack/`
> 3 `tmp_*` binary files that are different from build to build
> This should make it build either way:
> ```diff
> --- a/pkgs/by-name/ru/rustdesk/package.nix
> +++ b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -48,7 +48,13 @@
>      hash = "sha256-2MZOM+SHDrjFhCIHcFB7zABpwC7hNtS0XNFx2FpaqIE=";
>    };
> 
> -  cargoHash = "sha256-BYVqeuARE+B1AZLH0s5KlYz2/4qTB18LzzgiGBLXRYg=";
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-BYVqeuARE+B1AZLH0s5KlYz2/4qTB18LzzgiGBLXRYg=";
> +    postBuild = ''
> +      rm -rf $out/git/80174f8009f41565f0fa8c66dab90d4f9211ae16/.git
> +    '';
> +  };
> 
>    patches = [
>      ./make-build-reproducible.patch
> ```
