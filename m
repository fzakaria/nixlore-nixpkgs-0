From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 19:24:46 +0000
Message-ID: <440273.rc2328812902@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.e71ade9ba7c5@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.e71ade9ba7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328812902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -111,5 +111,9 @@ stdenv.mkDerivation rec {
>        lgpl2
>      ];
>      platforms = platforms.unix;
> +    # See:
> +    # * <https://gitlab.com/freepascal.org/fpc/source/-/issues/41045>
> +    # * <https://gitlab.com/freepascal.org/fpc/source/-/merge_requests/887>
> +    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;

The commit message doesn't say anything about the changed condition here. It was `isClang` before, now it is `isDarwin`. It would be good to give a reason for that change in the commit message.
