From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: make module and package withUWSM work
Date: Thu, 05 Nov 2026 16:48:02 +0000
Message-ID: <581387.rc4483298649@nixpkgs.nixlore.dev>
In-Reply-To: <581387@nixpkgs.nixlore.dev>
References: <581387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581387#discussion_r4483298649
X-GitHub-Login: JohnRTitor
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

The question here becomes is: whether UWSM is important enough to keep it enabled by default?
It makes a lot of things easier, indeed.

Setting it to false here, also means it rebuilding for those who keep it enabled.
