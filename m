From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 28 May 2026 11:25:07 +0000
Message-ID: <521962.rc3317404912@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3317298518@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3317298518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3317404912
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,20 +76,45 @@ buildDotnetModule rec {
> [...]
> -      --set OSU_DISABLE_ERROR_REPORTING 1
> +      ${
> +        lib.optionalString (
> +          nativeWayland && stdenvNoCC.hostPlatform.isLinux
> +        ) "--set SDL_VIDEODRIVER wayland"
> +      } \
> +      --set-default OSU_EXTERNAL_UPDATE_PROVIDER 1 \
> +      --set-default OSU_DISABLE_ERROR_REPORTING 1

imo this is needed for both and we should use --set not --set-default
