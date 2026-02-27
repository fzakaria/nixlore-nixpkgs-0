From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Fri, 27 Feb 2026 09:10:17 +0000
Message-ID: <494539.rc2863316226@nixpkgs.nixlore.dev>
In-Reply-To: <494539.patch.e81731a8b52d@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.patch.e81731a8b52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2863316226
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -2,24 +2,39 @@
> [...]
> +  makeBinaryWrapper,
>    versionCheckHook,
>    writableTmpDirAsHomeHook,
>  }:
>  
> +let
> +  dockerCliPlugins = [
> +    docker-buildx

I'm curious if depending on docker, and using whatever plugins it resolves to including would be better to reference here? e.g. `docker info` lists compose as well on my system - would compose be found properly (or is it just assumed to exist). I guess it ultimately doesn't matter if we're just trying to fix one issue that's cropped up, but...just feels like an omission overall. (Please forgive my ignorance if I'm off-base here - still entirely unaccustomed to nix packaging.)
