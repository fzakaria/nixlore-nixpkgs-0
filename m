From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:00:18 +0000
Message-ID: <501635.rc3036962108@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036891251@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036891251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036962108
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

you just do `pince` now and it'll see if you have pkexec or sudo installed and just run it for you. you don't need to escalate the /bin/pince, it'll do it for you depending on what you have installed. even if you want to keep using sudo, it does this for you now without the sudo prefix to the pince command.
