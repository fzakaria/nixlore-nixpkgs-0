From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Sun, 21 Jun 2026 07:47:46 +0000
Message-ID: <533657.rc3448086194@nixpkgs.nixlore.dev>
In-Reply-To: <533657.rc3447698104@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev> <533657.rc3447698104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#discussion_r3448086194
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -944,6 +944,7 @@ stdenv.mkDerivation (
>        teams = [ lib.teams.haskell ];
>        timeout = 24 * 3600;
>        platforms = lib.platforms.all;
> +      badPlatforms = [ "riscv64-linux" ];

Hi,

You're right, I did that to get the availableOn option:
`buildManpage ? lib.meta.availableOn stdenv.hostPlatform pandoc,`
But isn't needed if im using : 
`buildManpage ? !stdenvNoCC.buildPlatform.isRiscV64,`

Best Regards
