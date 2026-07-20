From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 19:29:03 +0000
Message-ID: <543700.rc3616983095@nixpkgs.nixlore.dev>
In-Reply-To: <543700.rc3615336645@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.rc3615336645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3616983095
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1243,33 +1243,33 @@ let
> [...]
>      ];
>      gdalraster = [ pkgs.proj ];
>      gdtools =
>        with pkgs;
>        [
>          cairo
> -        fontconfig.lib
> +        fontconfig

Indeed, the hash is different, but the closure size is identical

```
❯ nix path-info --size --closure-size  ./gdtools-with-lib
/nix/store/6jdll45x18xy5w3lclkqxsg7l2ybyflb-r-gdtools-0.5.1	    2882040	 2158043936

❯ nix path-info --size --closure-size  ./gdtools
/nix/store/5vfg03jxhd3glqxy02b2rrr3dzi70khy-r-gdtools-0.5.1	    2882040	 2158043936
```
