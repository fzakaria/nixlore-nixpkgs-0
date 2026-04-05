From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 14:39:13 +0000
Message-ID: <501635.rc3036938820@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036891251@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036891251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036938820
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -158,13 +158,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      cp -r GUI i18n libpince media tr AUTHORS COPYING COPYING.CC-BY PINCE.py THANKS $out/lib/pince/
>  
>      mkdir -p $out/bin
> -    ln -s $out/lib/pince/PINCE.py $out/bin/pince
> +    ln -s $out/lib/pince/PINCE.py $out/bin/.pince-wrapped

the wrapped version will use the shell script to properly load the env via either pkexec or sudo. this is needed to differentiate between the wrapped binary with all the nix patches, and the actual "bin" which does sudo or pkexec
