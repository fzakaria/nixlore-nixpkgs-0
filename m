From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 23:14:31 +0000
Message-ID: <563175.rc4099418526@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4097729566@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4097729566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4099418526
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

Quoting the manual:
```
<DIR PREFIX="DEFAULT" SALT="">
     This element contains a directory name which will be scanned for font files to include in the set of available fonts.

     If  'prefix'  is set to "default" or "cwd", the current working directory will be added as the path prefix prior to the value. If 'prefix' is set to "xdg", the value in the XDG_DATA_HOME environ‐
     ment variable will be added as the path prefix. please see XDG Base Directory Specification for more details. If 'prefix' is set to "relative", the path of current file will be added prior to the
     value.
```
No `XDG_DATA_DIRS` is mentioned.  Am I missing something?

Also, I do not follow how keeping it relates to user-provided FONTCONFIG_FILE.
