From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Wed, 03 Sep 2025 23:00:23 +0000
Message-ID: <439351.rc2320425550@nixpkgs.nixlore.dev>
In-Reply-To: <439351.rc2319461935@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev> <439351.rc2319461935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#discussion_r2320425550
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -90,6 +90,22 @@ self: super: {
> [...]
> +        overlays = [
> +          (self': super': {
> +            pkgsUutils = super';
> +          })
> +        ]
> +        ++ overlays;
> +        ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
> +          config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);

inherited from @SuperSandro2000's PR, will take a closer look.
