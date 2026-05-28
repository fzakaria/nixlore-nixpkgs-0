From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 28 May 2026 14:01:10 +0000
Message-ID: <521962.rc3318309014@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3299731280@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3299731280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3318309014
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -118,8 +150,9 @@ buildDotnetModule rec {
>        gepbird
>        thiagokokada
>        Guanran928
> +      philocalyst
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

this has negative sideeffects though (in general): CI will attempt to build, it fails,  someone has to push a fix (typically not the initial committer), etc so much churn for maybe no user.
If someone needs to mark it for windows, at least we confirm there is one user, that can confirm it worked at some point.
