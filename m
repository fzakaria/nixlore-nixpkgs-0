From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 14:23:26 +0000
Message-ID: <563175.rc4006161524@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4005527065@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4005527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006161524
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,18 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
> +    export XDG_DATA_DIRS="@wrapperSiteData@:$XDG_DATA_DIRS"
> +else
> +    export XDG_DATA_DIRS="@wrapperSiteData@"
> +fi
> +
> +if [[ -z $FONTCONFIG_FILE ]]
> +then
> +    export FONTCONFIG_FILE=@wrapperFontconfigFile@

> * Fonts can be added as dependencies to packages that need it like `all-the-icons.el`

You mean make the nix package of `all-the-icons.el` depend on fonts it needed so that `emacs.pkgs.withPackages (epkgs: [ epkgs.all-the-icons ])` will contain all the needed fonts, right?
