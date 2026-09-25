From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Fri, 25 Sep 2026 17:11:48 +0000
Message-ID: <563175.rc4106881341@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4106881341
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,21 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
> 
> +if [[ @withFontconfig@ == true ]]
> +then
> +    # Make sure that Emacs can find fonts even if the user has FONTCONFIG_FILE set,
> +    # but FONTCONFIG_FILE includes <dir prefix="xdg">fonts</dir> in it.
> +    export emacsWithPackages_siteData=@wrapperSiteData@
> +    export emacsWithPackages_xdgDataDirsWasSet="${XDG_DATA_DIRS+x}"
> +    export XDG_DATA_DIRS="@wrapperSiteData@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"

```suggestion
    export emacsWithPackages_siteData=@wrapperSiteData@
    export emacsWithPackages_xdgDataDirsWasSet="${XDG_DATA_DIRS+x}"
    # Make sure that Emacs can find fonts when
    # a user-provided FONTCONFIG_FILE has <dir prefix="xdg">fonts</dir> in it.
    export XDG_DATA_DIRS="@wrapperSiteData@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
```
should be more clear
