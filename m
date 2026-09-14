From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 15:35:57 +0000
Message-ID: <563175.rc4006839024@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4005527065@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4005527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006839024
X-GitHub-Login: HeitorAugustoLN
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

> You mean make the nix package of `all-the-icons.el` depend on fonts it needed so that `emacs.pkgs.withPackages (epkgs: [ epkgs.all-the-icons ])` will contain all the needed fonts, right?

Yes, currently `pkgs.emacs-all-the-icons-fonts` needs to be installed somewhere else.

> I was expecting a principled answer which analyzes how each config of the generated fontconfig file interacts with other config files such as those in ~/.config/fontconfig.

It doesn't interact with other configurations since `FONTCONFIG_FILE` overrides them, but configurations in `/etc/fonts/conf.d` are included by default, which also includes `~/.config/fontconfig` in `50-user.conf`. The config will always be overriden if an include sets something that was already set
