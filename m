From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: small refactor
Date: Wed, 27 Aug 2025 18:33:28 +0000
Message-ID: <437595.rc2304989570@nixpkgs.nixlore.dev>
In-Reply-To: <437595.patch.9192040894ca@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev> <437595.patch.9192040894ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595#discussion_r2304989570
X-GitHub-Login: RossSmyth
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

This is semantically different. Previously nasm was used on any platform as long as the version was greater than 8.0. Now it only uses nasm on x86. `nix eval nasm.meta.platforms` indicates that it works on many more platforms beyond x86, so why change it?
