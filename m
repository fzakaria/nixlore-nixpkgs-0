From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Sun, 21 Jun 2026 00:21:12 +0000
Message-ID: <533657.rc3447698104@nixpkgs.nixlore.dev>
In-Reply-To: <533657@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#discussion_r3447698104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -944,6 +944,7 @@ stdenv.mkDerivation (
>        teams = [ lib.teams.haskell ];
>        timeout = 24 * 3600;
>        platforms = lib.platforms.all;
> +      badPlatforms = [ "riscv64-linux" ];

This is incorrect. GHC supports riscv64 and can be built on it, _for_ it even with Nixpkgs. This forbids cross compiling GHC which is possible in Nixpkgs at least for some versions of GHC.
