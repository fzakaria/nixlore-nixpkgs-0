From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-clicker: 0.3.1 -> 0.4
Date: Fri, 21 Nov 2025 05:47:13 +0000
Message-ID: <463112.rc2548606101@nixpkgs.nixlore.dev>
In-Reply-To: <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
References: <463112@nixpkgs.nixlore.dev> <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463112#discussion_r2548606101
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -18,29 +21,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-+k3iZOv12WbqpeYbYjIXBIB4mO2DrY1pl+MJn2B+cZA=";
>    };
>  
> -  postPatch = ''
> -    sed -i 's|/usr|${wlr-protocols}|g' Makefile
> -  '';
> +  makeFlags = [ "CC=${lib.getExe cc}" ];

I guess

```suggestion
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
```

Should be enough?
