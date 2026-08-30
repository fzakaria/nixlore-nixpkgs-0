From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 30 Aug 2026 19:30:47 +0000
Message-ID: <547296.rc3890320874@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc3889605089@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc3889605089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r3890320874
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        --suffix PATH : "${
> +          lib.makeBinPath [
> +            _7zz
> +            bash
> +            glib # gio, gdbus
> +            python3Packages.python
> +            xdg-utils # xdg-open, xdg-mime, xdg-settings
> +          ]

From what I see, Amethyst first look in $PATH for `umu` and `me3` when they are needed, and fallback to downloading and managing them if they are not present in $PATH (well, in the case of `umu` it also tries other wine managers first).

So it *should* be fine as it is, although I haven't tested this as I don't own games which requires `me3` for modding, nor do I use `umu`. That being said, we might still want to bundle `umu` ourselves. As for `me3`, since it's only needed for Elder Rings (I think?) we may skip it, tho I don't see a downside to add it as well.
