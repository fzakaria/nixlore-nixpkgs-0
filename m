From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Sun, 22 Feb 2026 19:12:53 +0000
Message-ID: <475123.rc2838392281@nixpkgs.nixlore.dev>
In-Reply-To: <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2838392281
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> @@ -63,18 +63,24 @@ stdenv.mkDerivation rec {
> [...]
> -    badPlatforms = lib.platforms.bigEndian;
> +    # and above arch.h
> +    badPlatforms = builtins.concatLists (
> +      with lib.platforms;
> +      [
> +        bigEndian
> +        power
> +        riscv

32/64-bit RISC-V is checked for in [1.3's `arch.h`](https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/v1.3/webrtc/rtc_base/system/arch.h#L30-L36), and `pkgsCross.riscv<32,64>.webrtc-audio-processing_1` builds on my end.
