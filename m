From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Mon, 30 Mar 2026 08:22:17 +0000
Message-ID: <500040.rc3008279110@nixpkgs.nixlore.dev>
In-Reply-To: <500040.patch.a3d0205f3944@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.patch.a3d0205f3944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3008279110
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
> @@ -37,12 +38,11 @@ buildPythonPackage rec {
>    # tests are travis-specific
>    doCheck = false;
>  
> -  postInstall = ''
> -    install -dm755 "$out/share/fonts/OTF/"
> -    install -dm755 "$out/etc/fonts/conf.d"
> -    install -m644 "font/PowerlineSymbols.otf" "$out/share/fonts/OTF/PowerlineSymbols.otf"
> -    install -m644 "font/10-powerline-symbols.conf" "$out/etc/fonts/conf.d/10-powerline-symbols.conf"

`installFonts` hook didn't do anything with `.conf`, would you like to just drop out it?
