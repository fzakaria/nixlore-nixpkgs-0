From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 19:43:27 +0000
Message-ID: <521962.rc3299721425@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299721425
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,20 +76,45 @@ buildDotnetModule rec {
> [...]
> -      --set OSU_EXTERNAL_UPDATE_PROVIDER 1 \
> -      --set OSU_DISABLE_ERROR_REPORTING 1
> +      ${
> +        lib.optionalString (
> +          nativeWayland && stdenvNoCC.hostPlatform.isLinux
> +        ) "--set SDL_VIDEODRIVER wayland"
> +      } \
> +      --set-default OSU_EXTERNAL_UPDATE_PROVIDER 1 \

please see my comments on --set-default in a earlier  (same for the other --set-default usages)
