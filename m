From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 20:10:42 +0000
Message-ID: <563175.rc4098003754@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4098003754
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
> +if [[ @withFontconfig@ == true ]]
> +then
> +    export FONTCONFIG_FILE=@wrapperFontconfigFile@

We should undo `FONTCONFIG_FILE` for sub Emacs started from the wrapped Emacs, like we do for other things: https://github.com/NixOS/nixpkgs/blob/1a116211b9c2f77ec17530eb38187bb2b9596a5c/pkgs/applications/editors/emacs/site-start.el#L20-L50


Could also use an ERT test to prevent regression on this.
