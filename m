From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Mon, 16 Mar 2026 16:28:47 +0000
Message-ID: <481112.rc2941520087@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2941520087
X-GitHub-Login: azban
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

https://github.com/azban/nixpkgs/commit/49630b934131d67926cc6b61305f1d19140fbb1f

This patch fixes the check for existing files, and may make it easier for debugging in the future if they move the po files somewhere else, or otherwise change how they are doing things there.
