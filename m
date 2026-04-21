From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set meta.{position,license,teams,identifiers.cpeParts}
Date: Tue, 21 Apr 2026 21:10:11 +0000
Message-ID: <512181.rc3120324140@nixpkgs.nixlore.dev>
In-Reply-To: <512181.rc3120254125@nixpkgs.nixlore.dev>
References: <512181@nixpkgs.nixlore.dev> <512181.rc3120254125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512181#discussion_r3120324140
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -162,10 +162,15 @@ let
> [...]
>  
> -      meta = {
> -        description = "The default build environment for Unix packages in Nixpkgs";
> -        platforms = lib.platforms.all;
> -      };
> +      meta =
> +        let
> +          pos = builtins.unsafeGetAttrPos "pname" stdenv;

Oh wait currently it `pkgs/stdenv/generic/default.nix:107`, why is that not doing it for `name`? :thinking: 
Line 107 is `inherit name pname version;`
