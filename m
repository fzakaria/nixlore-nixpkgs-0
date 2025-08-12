From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 17:06:43 +0000
Message-ID: <431756.rc2270583089@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270583089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -319,12 +386,12 @@ let
>      let
>        # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
>        # no package has `doCheck = true`.
> -      doCheck' = doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> -      doInstallCheck' = doInstallCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +      doCheck' = doCheck && canExecuteHostOnBuild;
> +      doInstallCheck' = doInstallCheck && canExecuteHostOnBuild;

Dates to August 2018:

- https://github.com/NixOS/nixpkgs/pull/44517
