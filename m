From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 19:42:46 +0000
Message-ID: <521962.rc3299718703@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3299077571@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3299077571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299718703
X-GitHub-Login: stepbrobd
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

i wouldnt use --set-default here because:

OSU_EXTERNAL_UPDATE_PROVIDER is to forbid osu attempt to rewrite itself when there's a new update (nix is the pkg manager here), see more here: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334633268

OSU_DISABLE_ERROR_REPORTING is for sentry on the osu side, source build should disable this
