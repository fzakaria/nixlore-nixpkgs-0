From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlink: fix build on darwin
Date: Wed, 24 Sep 2025 12:43:58 +0000
Message-ID: <433166.rc2375670532@nixpkgs.nixlore.dev>
In-Reply-To: <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
References: <433166@nixpkgs.nixlore.dev> <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433166#discussion_r2375670532
X-GitHub-Login: jwillikers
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

The `with lib.platforms;` here allows you to drop `lib.platforms`, so you can just do:

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
```
