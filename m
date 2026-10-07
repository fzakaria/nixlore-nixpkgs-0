From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:28:21 +0000
Message-ID: <571327.rc4208725976@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208725976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -55,19 +52,13 @@ let
>          pkg-config
>          orc
>        ];
> -      pythonNative = with python.pythonOnBuildForHost.pkgs; [
> -        mako
> -        six
> -      ];
> +      pythonNative = [ python.pythonOnBuildForHost.pkgs.mako ];

Would be nice to keep the 1 line per package formatting - `nixfmt` without the `--strict` argument doesn't mind this.
