From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyre-fonts: 2.005 -> 2.501; modernize
Date: Mon, 09 Feb 2026 17:01:22 +0000
Message-ID: <467432.rc2783613475@nixpkgs.nixlore.dev>
In-Reply-To: <467432.patch.c9d70a11beb6@nixpkgs.nixlore.dev>
References: <467432@nixpkgs.nixlore.dev> <467432.patch.c9d70a11beb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467432#discussion_r2783613475
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
> @@ -4,21 +4,21 @@
> [...]
>    };
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/truetype
> -    cp *.otf $out/share/fonts/truetype
> +    install -Dm444 -t $out/share/fonts/opentype */*.otf

I greatly appreciate using long options in scripts for the enhanced readability they provide. (Also because I just cannot remember the short options very well).

In this case I believe this to be

```suggestion
    install -D --mode 444 --target-directory $out/share/fonts/opentype */*.otf
```

`-D` does not seem to have a long option. Am I missing something?
