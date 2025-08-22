From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_8{,-headless,-full}: init at 8.0
Date: Fri, 22 Aug 2025 22:14:56 +0000
Message-ID: <435958.rc2294840768@nixpkgs.nixlore.dev>
In-Reply-To: <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev> <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958#discussion_r2294840768
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -803,10 +823,11 @@ stdenv.mkDerivation (
> [...]
>        perl
>        pkg-config
> -      yasm
>      ]
>      # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
>      ++ (if versionOlder version "5" then [ texinfo6 ] else [ texinfo ])
> +    # 8.0 is only compatible with nasm, and we don't want to rebuild all older ffmpeg builds at this moment.
> +    ++ (if versionOlder version "8.0" then [ yasm ] else [ nasm ])

Same here. 
Also nasm should only be needed on x86 and would do nothing on other architectures.
