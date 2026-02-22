From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Sun, 22 Feb 2026 22:02:44 +0000
Message-ID: <475123.rc2838564098@nixpkgs.nixlore.dev>
In-Reply-To: <475123.rc2838392281@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.rc2838392281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2838564098
X-GitHub-Login: nwf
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

Oh, I see, I think; I skimmed https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/commit/f89958d82420cc02c7d80cf8f365e6ed57546c92 too quickly.
