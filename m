From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: fix build on FreeBSD
Date: Mon, 23 Feb 2026 14:35:40 +0000
Message-ID: <492527.rc2841195338@nixpkgs.nixlore.dev>
In-Reply-To: <492527.rc2836359407@nixpkgs.nixlore.dev>
References: <492527@nixpkgs.nixlore.dev> <492527.rc2836359407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492527#discussion_r2841195338
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -102,10 +102,14 @@ let
> [...]
> +      ++ lib.optional stdenv.hostPlatform.isFreeBSD evdev-proto
>        ++ lib.optional finalAttrs.enableXWayland xwayland
>        ++ extraBuildInputs;
>  
> -      mesonFlags = lib.optional (!finalAttrs.enableXWayland) "-Dxwayland=disabled";
> +      mesonFlags =
> +        lib.optional (!finalAttrs.enableXWayland) "-Dxwayland=disabled"
> +        ++ lib.optional (!stdenv.hostPlatform.isLinux) "-Dallocators=gbm";

I think the optional is a bit clearer than an if, but `lib.meson*` is a bit better imo
