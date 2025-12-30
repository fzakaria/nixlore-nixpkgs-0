From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Tue, 30 Dec 2025 00:22:46 +0000
Message-ID: <475123.rc2651982852@nixpkgs.nixlore.dev>
In-Reply-To: <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2651982852
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> @@ -63,18 +63,17 @@ stdenv.mkDerivation rec {
> [...]
>            ++ lib.platforms.x86
>          );
> -    # BE platforms are unsupported
> +    # BE platforms are unsupported, as are power and riscv
>      # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
> -    badPlatforms = lib.platforms.bigEndian;
> +    # and above arch.h
> +    badPlatforms = with lib.platforms; [ bigEndian power riscv ];

Sorry i should have formatted it properly, the CI is not happy 😅:
```
> diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> index 0a09e57c9..b6537203b 100644
> --- a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> +++ b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> @@ -74,6 +74,10 @@ stdenv.mkDerivation rec {
>      # BE platforms are unsupported, as are power and riscv
>      # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
>      # and above arch.h
> -    badPlatforms = with lib.platforms; [ bigEndian power riscv ];
> +    badPlatforms = with lib.platforms; [
> +      bigEndian
> +      power
> +      riscv
> +    ];
>    };
```
