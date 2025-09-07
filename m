From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 19:39:43 +0000
Message-ID: <440273.rc2328817878@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328812902@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328812902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328817878
X-GitHub-Login: emilazy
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

I don’t think I had any reason to make that change, so I’ve just put it back to looking at Clang instead.
