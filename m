From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 30 Aug 2026 18:00:20 +0000
Message-ID: <547296.rc3890114991@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc3889605089@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc3889605089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r3890114991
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

See https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/3a49319af5a0168d2ce8e565f8af1b0117b8ca14/src/Utils/mod_install.py#L992.

I don't know why they didn't put it in the requirements, I found this out after being unable to extract a rar archive, the GUI said it was falling back to `bsdtar`. So I just grepped thru the source code to see what exactly it was doing.
