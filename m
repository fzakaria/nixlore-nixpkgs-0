From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Mon, 30 Mar 2026 18:25:36 +0000
Message-ID: <504978.rc3011480352@nixpkgs.nixlore.dev>
In-Reply-To: <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3011480352
X-GitHub-Login: pancaek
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

It seems odd to me to phrase this as a suggestion and warning when this PR provides no way for the package author to acknowledge and silence the warning, if they choose.
