From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 15:46:01 +0000
Message-ID: <563175.rc4303309643@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303309643
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -53,6 +53,27 @@ export emacsWithPackages_siteLispNative=@wrapperSiteLispNative@
> [...]
> +    then
> +        export emacsWithPackages_xdgDataDirsWasSet=x
> +    else
> +        export emacsWithPackages_xdgDataDirsWasSet=""
> +    fi
> +    # Make sure that Emacs can find fonts when a user-provided FONTCONFIG_FILE
> +    # has <dir prefix="xdg">fonts</dir> in it.
> +    export XDG_DATA_DIRS="@wrapperSiteData@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"

Nice comment!  I am pretty sure future readers will benefit from it.
