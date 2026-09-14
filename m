From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 14:20:00 +0000
Message-ID: <563175.rc4006129335@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4005527065@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4005527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006129335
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

> From what I've tested yes, it still finds fonts defined by NixOS or home-manager

I was expecting a principled answer which analyzes how each config of the generated fontconfig file interacts with other config files such as those in ~/.config/fontconfig.

For example, since `<rescan> <int>30</int> </rescan>` is in the generated file, can this config be overridden in ~/.config/fontconfig?  If not, what happens if ~/.config/fontconfig specifies a different value?

For example, does duplicated items in `<dir>` affect performance?  Should we avoid those duplicated items?

These questions apply to all configs in the generated file.
