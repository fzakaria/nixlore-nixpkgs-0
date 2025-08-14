From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Thu, 14 Aug 2025 18:46:54 +0000
Message-ID: <433455.rc2277463466@nixpkgs.nixlore.dev>
In-Reply-To: <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev> <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#discussion_r2277463466
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -13,18 +13,18 @@
> [...]
> -        hash = "sha256-oXwC4criDox8rac7mnJroqxMNKU7k+y7JQqc88XoRFc=";
> +        hash = "sha256-DK+AIk90AC/KjZR0yBMHaRF7ajuX+UvT8rqDVdL678M=";
>        }
>      else
>        fetchurl {
>          url = "https://download.sweetscape.com/010EditorMac64Installer${finalAttrs.version}.dmg";
> -        hash = "sha256-RZtFV3AbE5KfzW18usW0FS/AnX8Uets/RkVayBAODQ4=";
> +        hash = "sha256-GZ5ej4z1+0JhfbMww5LKa2aDN0cmyLp6Bi+XZpDqVsE=";

Seems like this is the wrong hash for darwin:

```
 010EditorMac64Installer16.0.dmg> 
010EditorMac64Installer16.0.dmg> trying https://download.sweetscape.com/010EditorMac64Installer16.0.dmg
010EditorMac64Installer16.0.dmg>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
010EditorMac64Installer16.0.dmg>                                  Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin' from 'https://cache.nixos.org'...
010EditorMac64Installer16.0.dmg> 100 37.2M  100 37.2M    0     0  17.2M      0  0:00:02  0:00:02 --:--:-- 17.2M
error: hash mismatch in fixed-output derivation '/nix/store/003ghwd3idadb5r8vlh5xb2mbdqqmw64-010EditorMac64Installer16.0.dmg.drv':
         specified: sha256-GZ5ej4z1+0JhfbMww5LKa2aDN0cmyLp6Bi+XZpDqVsE=
            got:    sha256-TWatSVqm9a+bVLXtJjiWAtkcB7qZqoeJ7Gmr62XUVz4=
```
