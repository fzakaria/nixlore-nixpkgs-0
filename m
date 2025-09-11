From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcache-tools: 1.0.8 -> 1.1
Date: Thu, 11 Sep 2025 02:06:30 +0000
Message-ID: <441847.rc2338324743@nixpkgs.nixlore.dev>
In-Reply-To: <441847.rc2337657939@nixpkgs.nixlore.dev>
References: <441847@nixpkgs.nixlore.dev> <441847.rc2337657939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441847#discussion_r2338324743
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcache-tools/package.nix b/pkgs/by-name/bc/bcache-tools/package.nix
> @@ -28,34 +26,31 @@ stdenv.mkDerivation rec {
> [...]
>          -e "/INSTALL.*dracut\/module-setup.sh/d" \
> -        -e "s/pkg-config/$PKG_CONFIG/" \
> +        -e "/INSTALL.*probe-bcache/d" \
>          -i Makefile
> +    # * Remove probe-bcache which is handled by util-linux
> +    # * Replace bcache-register binary with a write to sysfs
> +    sed -e "/probe-bcache/d" \
> +        -e "s@.*bcache-register.*@RUN+=\"${bash}/bin/sh -c 'echo \$tempnode > /sys/fs/bcache/register'\"@" \

I realized I just needed to replace the whole "bcache-register $tempnode" expression.
I will push the changes.
