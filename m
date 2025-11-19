From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greetd: only define legacy passthrus on `allowAliases`
Date: Wed, 19 Nov 2025 05:02:26 +0000
Message-ID: <462786.rc2540551923@nixpkgs.nixlore.dev>
In-Reply-To: <462786.patch.5de850caa490@nixpkgs.nixlore.dev>
References: <462786@nixpkgs.nixlore.dev> <462786.patch.5de850caa490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462786#discussion_r2540551923
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
> @@ -49,17 +50,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -        qtgreet
> -        regreet
> -        tuigreet
> -        wlgreet
> -        ;
> -    }
> +    lib.optionalAttrs config.allowAliases (
> +      lib.mapAttrs warnPassthru {

actually no, i want to shave off unnecessary eval
