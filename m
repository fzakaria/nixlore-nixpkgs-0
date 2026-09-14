From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 14:06:14 +0000
Message-ID: <563175.rc4006004864@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4005527065@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4005527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4006004864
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

**What are the benefits of this PR, compared to installing fonts system-wide?**

- Portability (e.g. you can run my emacs configuration without Geist fonts installed, but since my emacs package includes it, it will not look broken)
- Fonts can be added as dependencies to packages that need it like `all-the-icons.el`
- Fonts are available only to Emacs

**What are the disadvantages of this PR?**

Honestly not sure if there is any

**Will this fontconfig file work well with the default fontconfig files in `~/.config/fontconfig/`?**

From what I've tested yes, it still finds fonts defined by NixOS or home-manager, it should also work with other distros as well.
