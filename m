From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 10:13:47 +0000
Message-ID: <568738.rc4246867348@nixpkgs.nixlore.dev>
In-Reply-To: <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4246867348
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -288,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxrandr
>      fontconfig
>    ]
> -  ++ lib.optionals (atLeast11 && !atLeast21) [
> +  ++ lib.optionals (between "11" "22") [

AFAICT `!versionAtLeast` is the same as `versionOlder`: there is no need to offset the `21` up to `22`.

`atLeast11` means `11<=v`
`!atLeast21` means `v<21`

`between "11" "22"` means `11<=v<22`

So we're also matching v==21 now

There is another instance of this below.
