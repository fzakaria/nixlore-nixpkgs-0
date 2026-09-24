From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 23:33:33 +0000
Message-ID: <563175.rc4099530255@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4097729566@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4097729566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4099530255
X-GitHub-Login: jian-lin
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

Yeah, XDG_DATA_DIRS indeed is used: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/6f27f42e6140030715075aa3bd3e5cc9e2fdc6f1.

> If a user sets FONTCONFIG_FILE and adds fonts in emacs.pkgs.withPackages it would not appear, if a user provides FONTCONFIG_FILE, but it has `<dir prefix="xdg">fonts</dir>` it would work normally

Makes sense.

Could use a test or comment to prevent it from being removed unexpectedly in the future.
