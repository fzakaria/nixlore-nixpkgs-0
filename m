From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: make module and package withUWSM work
Date: Fri, 06 Nov 2026 02:56:04 +0000
Message-ID: <581387.rc4488543156@nixpkgs.nixlore.dev>
In-Reply-To: <581387.rc4483298649@nixpkgs.nixlore.dev>
References: <581387@nixpkgs.nixlore.dev> <581387.rc4483298649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581387#discussion_r4488543156
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -55,7 +55,7 @@
>    debug ? false,
>    enableXWayland ? true,
>    withSystemd ? lib.meta.availableOn gcc16Stdenv.hostPlatform systemdLibs,
> -  withUWSM ? withSystemd,
> +  withUWSM ? false,

The [Hyprland](https://wiki.hypr.land/useful-utilities/uwsm/) documentation states that:
> Please note uwsm is for advanced users and has its issues and additional quirks.

I think on that basis alone defaulting to `false` is the more reasonable option. This is what `programs.hyprland` does.

That said, I think the best approach to support both parties (those using UWSM and those not using it) is to default to building with UWSM and then provide a wrapper for a variant without UWSM as was proposed in https://github.com/NixOS/nixpkgs/issues/496640#issuecomment-4000153561.

The prior merged [PR](https://github.com/NixOS/nixpkgs/pull/576493) breaks caching for those who do not use UWSM, but this PR will break caching for those who do. Whereas prior to the aforementioned PR being merged it worked for everyone.

Using a wrapper should allow the status-quo to be maintained. If a wrapper is not feasible then we will either have to revert the aforementioned PR or provide builds of both variants.

But my main concern at this point is NixOS 26.11, if we do not do something, I think there will be many issues reported by end users having to build Hyprland locally.
