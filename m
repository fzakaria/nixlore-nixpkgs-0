From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlink: fix build on darwin
Date: Wed, 24 Sep 2025 14:04:57 +0000
Message-ID: <433166.rc2375924746@nixpkgs.nixlore.dev>
In-Reply-To: <433166.rc2375670532@nixpkgs.nixlore.dev>
References: <433166@nixpkgs.nixlore.dev> <433166.rc2375670532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433166#discussion_r2375924746
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -43,8 +47,8 @@ rustPlatform.buildRustPackage rec {
>        mit # or
>        asl20
>      ];
> -    platforms = with lib.platforms; linux ++ darwin ++ windows;
> -    broken = !stdenv.hostPlatform.isLinux;
> +    platforms = with lib.platforms; linux ++ lib.platforms.darwin ++ windows;

This actually does not work, as we have darwin as a more specific symbol through the function arg at the top of the file. Tried this but it broke. Hence why I did it like this
