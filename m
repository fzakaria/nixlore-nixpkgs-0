From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Mon, 23 Mar 2026 06:50:40 +0000
Message-ID: <501873.rc2973194431@nixpkgs.nixlore.dev>
In-Reply-To: <501873.patch.4e9826d86de1@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.patch.4e9826d86de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2973194431
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/techmino/ccloader.nix b/pkgs/by-name/te/techmino/ccloader.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    gcc -shared cold_clear_wrapper.c -lcold_clear -lluajit-${luajit.luaversion} -o CCLoader.so
> +    cc -shared cold_clear_wrapper.c -lcold_clear -lluajit-${luajit.luaversion} -o CCLoader.so

Using $CC is even more general as it works with cross compilation
```suggestion
    $CC -shared cold_clear_wrapper.c -lcold_clear -lluajit-${luajit.luaversion} -o CCLoader.so
```
