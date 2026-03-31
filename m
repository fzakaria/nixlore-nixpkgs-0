From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Tue, 31 Mar 2026 06:58:03 +0000
Message-ID: <504978.rc3013911238@nixpkgs.nixlore.dev>
In-Reply-To: <504978.rc3011480352@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.rc3011480352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3013911238
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -41,10 +41,27 @@ installFonts() {
> [...]
>    installFont 'psf' "$out/share/consolefonts"
> +  installFont 'conf' "$out/etc/fonts/conf.d"
> 
>    if [ -n "${webfont-}" ]; then
>      installFont 'woff' "$webfont/share/fonts/woff"
>      installFont 'woff2' "$webfont/share/fonts/woff2"
> +  elif [[ -n "$(find -iname "*.{woff, woff2}")" ]]; then
> +    nixWarnLog read -r -d '' MY_STRING <<EOF

Fixed all you have to set is dontWarnWoffFiles to true.
