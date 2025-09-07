From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Sun, 07 Sep 2025 18:54:49 +0000
Message-ID: <439351.rc2328803845@nixpkgs.nixlore.dev>
In-Reply-To: <439351.rc2319461935@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev> <439351.rc2319461935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#discussion_r2328803845
X-GitHub-Login: SuperSandro2000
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

I copy pasted this from musl. It might be unecassary or I forgot to change something. I did this by now a few years ago and probably forgot most things about it already.
