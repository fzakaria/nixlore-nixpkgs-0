From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 04:06:24 +0000
Message-ID: <563175.rc4301276719@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4106806643@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4106806643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4301276719
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,21 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
> +    export emacsWithPackages_siteData=@wrapperSiteData@
> +    export emacsWithPackages_xdgDataDirsWasSet="${XDG_DATA_DIRS+x}"
> +    export XDG_DATA_DIRS="@wrapperSiteData@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
> +
> +    if [[ -z ${FONTCONFIG_FILE+x} ]]
> +    then
> +        export emacsWithPackages_fontconfigFile=@wrapperFontconfigFile@
> +        export FONTCONFIG_FILE=@wrapperFontconfigFile@

I switched to xwfb-run since KDE and GNOME removed X11 support (and most people already switched to Wayland), I thought it would be better to test it on xwayland instead of X11. I can revert it if you want
