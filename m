From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Tue, 31 Mar 2026 17:48:05 +0000
Message-ID: <504978.rc3017399201@nixpkgs.nixlore.dev>
In-Reply-To: <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3017399201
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
> +  elif [[ "${dontWarnWoffFiles-}" != 1 && -n "$(find . \( -iname "*.woff" -o -iname "*.woff2" \) -print -quit)" ]]; then
> +    nixWarnLog "Please consider adding \"webfont\" to outputs or initalize it to install woff/woff2 files. Set dontWarnWoffFiles=1 to suppress."

```suggestion
  elif [[ "${dontInstallWebfonts-}" != 1 && -n "$(find . \( -iname "*.woff" -o -iname "*.woff2" \) -print)" ]]; then
    echo "warning: Please consider adding \"webfont\" to outputs to install woff/woff2 files. Or, set dontInstallWebfonts to suppress this warning."
```
It seems to me that unlike `nixErrorLog`, the warn equivalent isn't automatically shown while building in this case, during testing I was unable to see your original warning.

This is a small suggestion for clarity, as well as to match the naming of the flag to the style the hook is already using.
