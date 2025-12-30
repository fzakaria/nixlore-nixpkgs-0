From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Tue, 30 Dec 2025 00:15:46 +0000
Message-ID: <475123.rc2651976297@nixpkgs.nixlore.dev>
In-Reply-To: <475123.rc2651917393@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.rc2651917393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2651976297
X-GitHub-Login: nwf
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
> +    badPlatforms = [ platforms.bigEndian platforms.power platforms.riscv ];

Huh.  I wonder if something got lost in cherry-picking from the 25.11 branch to `master`.  Thanks!
