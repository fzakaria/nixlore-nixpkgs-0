From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 20:16:47 +0000
Message-ID: <571327.rc4211525922@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.1d5b56ecb0d8@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.1d5b56ecb0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4211525922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
> @@ -222,22 +210,16 @@ let
> [...]
> -                  lndir -silent ${pkg}/bin ./bin
> -                fi
> -              '') extraPackages
> -            )
> -          )}
> +          ${lib.concatMapStringsSep "\n" (pkg: ''
> +            if [[ -d ${lib.getBin pkg}/bin/ ]]; then
> +              lndir -silent ${pkg}/bin ./bin

`lib.getBin` should be used here too
