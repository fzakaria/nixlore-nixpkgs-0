From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 21:04:56 +0000
Message-ID: <521962.rc3299943584@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3299731280@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3299731280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299943584
X-GitHub-Login: philocalyst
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

My policy is just innocent-until-proven-guilty -- which is a pattern I've seen elsewhere. I think if the build is supported upstream then it should be included until reason to add to brokenPlatforms
