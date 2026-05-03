From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Sun, 03 May 2026 21:33:59 +0000
Message-ID: <504978.rc3178804077@nixpkgs.nixlore.dev>
In-Reply-To: <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3178804077
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -41,11 +41,11 @@ installFonts() {
> [...]
>    installFont 'psf' "$out/share/consolefonts"
> -  installFont 'psfu' "$out/share/consolefonts"
>  
>    if [ -n "${webfont-}" ]; then
>      installFont 'woff' "$webfont/share/fonts/woff"
>      installFont 'woff2' "$webfont/share/fonts/woff2"
> +  elif [[ "${dontInstallWebfonts-}" != 1 && -n "$(find . \( -iname "*.woff" -o -iname "*.woff2" \) -print)" ]]; then
> +    nixErrorLog "Please consider adding \"webfont\" to outputs to install woff/woff2 files. Or, set dontInstallWebfonts to silence this." "warning: Please consider adding \"webfont\" to outputs to install woff/woff2 files. Or, set dontInstallWebfonts to silence this."

```suggestion
    nixErrorLog "Please consider adding \"webfont\" to outputs to install woff/woff2 files."
    nixErrorLog "Or, set dontInstallWebfonts to silence this." 
    exit 1
```
