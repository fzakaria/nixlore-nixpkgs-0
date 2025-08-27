From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: small refactor
Date: Wed, 27 Aug 2025 18:40:43 +0000
Message-ID: <437595.rc2305005954@nixpkgs.nixlore.dev>
In-Reply-To: <437595.rc2304989570@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev> <437595.rc2304989570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595#discussion_r2305005954
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -826,8 +827,7 @@ stdenv.mkDerivation (
>        perl
>        pkg-config
>      ]
> -    # 8.0 is only compatible with nasm, and we don't want to rebuild all older ffmpeg builds at this moment.
> -    ++ (if versionOlder version "8.0" then [ yasm ] else [ nasm ])
> +    ++ optionals stdenv.hostPlatform.isx86 [ nasm ]

and ffmpeg it self also only ever made use of yasm and nasm when on x86 and otherwise just ignored it.
