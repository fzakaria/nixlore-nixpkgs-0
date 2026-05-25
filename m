From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 16:09:59 +0000
Message-ID: <521962.rc3299077571@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299077571
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,20 +76,41 @@ buildDotnetModule rec {
> [...]
> -      ${lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"} \
> +      ${
> +        lib.optionalString (
> +          nativeWayland && stdenvNoCC.hostPlatform.isLinux
> +        ) "--set SDL_VIDEODRIVER wayland"
> +      } \
>        --set OSU_EXTERNAL_UPDATE_PROVIDER 1 \
>        --set OSU_DISABLE_ERROR_REPORTING 1

Launching `osu!` on my linux + wayland only machine does nothing. I am not sure how to run the program verbosely (without using strace). 
I wonder if `OSU_DISABLE_ERROR_REPORTING=0` would show me more errors. Would it make sense to have `--set-default` instead ? to let user override it
