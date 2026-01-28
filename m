From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-with-plugs: enable strictDeps
Date: Wed, 28 Jan 2026 01:33:01 +0000
Message-ID: <484270.rc2734489002@nixpkgs.nixlore.dev>
In-Reply-To: <484270.patch.6a5470f4a0b2@nixpkgs.nixlore.dev>
References: <484270@nixpkgs.nixlore.dev> <484270.patch.6a5470f4a0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484270#discussion_r2734489002
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
> @@ -47,11 +48,12 @@ stdenv.mkDerivation {
> [...]
>    allowSubstitutes = false;
> +  strictDeps = true;
>  
>    installPhase = ''
>      mkdir -p $out
>      for i in $(cat $pathsPath); do
> -      ${lndir}/bin/lndir -silent $i $out
> +      lndir -silent $i $out

would it be better to use lib.getExe? im not sure tbh...
