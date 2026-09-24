From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 23:10:56 +0000
Message-ID: <563175.rc4099395577@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4097729566@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4097729566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4099395577
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,18 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
>  export emacsWithPackages_siteLispNative=@wrapperSiteLispNative@
>  
> +if [[ -n $XDG_DATA_DIRS ]]
> +then
> +    export XDG_DATA_DIRS="@wrapperSiteData@:$XDG_DATA_DIRS"
> +else
> +    export XDG_DATA_DIRS="@wrapperSiteData@"
> +fi

it is read by in the default configuration because of `<dir prefix="xdg">fonts</dir>`. I would recommend keeping it, if we are going to respect user set FONTCONFIG_FILE or else it wouldnt work
