From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Fri, 25 Sep 2026 17:01:45 +0000
Message-ID: <563175.rc4106806643@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4106806643
X-GitHub-Login: jian-lin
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

`xvfb-run` [sets][1] `FONTCONFIG_FILE`.  To test our `FONTCONFIG_FILE`, we have to unset `xvfb-run`'s `FONTCONFIG_FILE` first.

[1]: https://github.com/NixOS/nixpkgs/blob/801189b3291ccda1a8af15e86a47f6b8ff63f704/pkgs/tools/misc/xvfb-run/default.nix#L52
