From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 23:28:53 +0000
Message-ID: <563175.rc4099503090@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4097729566@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4097729566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4099503090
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

Not sure why it is not mentioned in the manual, but it is on the [source code](https://github.com/fontconfig/fontconfig/blob/bd8f7b597de96761750d0365abb49b19d2f8d5c3/src/fccfg.c#L2576)

> Also, I do not follow how keeping it relates to user-provided FONTCONFIG_FILE.

If a user sets FONTCONFIG_FILE and adds fonts in emacs.pkgs.withPackages it would not appear, if a user provides FONTCONFIG_FILE, but it has `<dir prefix="xdg">fonts</dir>` it would work normally
