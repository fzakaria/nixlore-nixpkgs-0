From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 21 May 2026 18:08:32 +0000
Message-ID: <521962.rc3283364517@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3282803627@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3282803627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3283364517
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -38,14 +39,17 @@ buildDotnetModule rec {
> [...]
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +    copyDesktopItems
>    ];
>  
>    runtimeDeps = [
>      ffmpeg
> -    alsa-lib

If I had consistent access to a linux machine I would totally test this out, but for now the easiest thing is just to move this back! Maybe in a future update?
