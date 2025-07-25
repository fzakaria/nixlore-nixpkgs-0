From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: build on platform without ucx
Date: Fri, 25 Jul 2025 09:50:39 +0000
Message-ID: <427890.rc2230673135@nixpkgs.nixlore.dev>
In-Reply-To: <427890.patch.26d9aac34774@nixpkgs.nixlore.dev>
References: <427890@nixpkgs.nixlore.dev> <427890.patch.26d9aac34774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427890#discussion_r2230673135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -201,7 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
>          part1 = [
>            "mpi"
>          ]
> -        ++ lib.optionals stdenv.hostPlatform.isLinux [ "shmem" ];
> +        ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform ucx) [ "shmem" ];

Nice! Impressively accurate!
