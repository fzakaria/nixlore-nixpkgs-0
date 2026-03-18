From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Wed, 18 Mar 2026 21:10:25 +0000
Message-ID: <481112.rc2956275467@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2941520087@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2941520087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2956275467
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -630,40 +222,30 @@ stdenv.mkDerivation rec {
> [...]
> -      exit 1
> -    fi
> +    patchShebangs .
> 
>      cp -f --no-preserve=mode ${locales}/po/LINGUAS ${locales}/po/*.po po
> 
> -    ./bootstrap --no-git --gnulib-srcdir=${gnulib}
> +    ./bootstrap --skip-po --no-git --gnulib-srcdir=${gnulib}

I'll merge it but if you find a way for using a pre-bootstrapped source and have it work with patches we add in i'd be really grateful over doing what we currently are doing
