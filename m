From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 04:06:39 +0000
Message-ID: <563175.rc4301277554@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4106813509@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4106813509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4301277554
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,21 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
> +then
> +    # Make sure that Emacs can find fonts even if the user has FONTCONFIG_FILE set,
> +    # but FONTCONFIG_FILE includes <dir prefix="xdg">fonts</dir> in it.
> +    export emacsWithPackages_siteData=@wrapperSiteData@
> +    export emacsWithPackages_xdgDataDirsWasSet="${XDG_DATA_DIRS+x}"
> +    export XDG_DATA_DIRS="@wrapperSiteData@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
> +
> +    if [[ -z ${FONTCONFIG_FILE+x} ]]

Didn't know about it, switched to it now
