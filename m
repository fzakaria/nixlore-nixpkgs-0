From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 11:53:14 +0000
Message-ID: <547296.rc4454295109@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4454295109
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +            fuse-overlayfs # non-nixos
> +            glib # gio, gdbus
> +            libarchive # bsdtar
> +            me3
> +            umu-launcher # umu-run
> +            util-linux # flock, ionice, mountpoint
> +            vgmstream # vgmstream-cli
> +            xdg-utils # xdg-open, xdg-mime, xdg-settings

A pattern I personally like, is introducing a `runtimeInputs` derivation attr, and then doing `PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}`.

This makes it easier for end-users to add/remove things from the wrapper PATH.

Further, sometimes it is nice to move the wrapper to a separate package (and rename the base package `-unwrapped`). This means changes to the wrapper itself do not trigger a rebuild for the base package, making overrides cheaper. If the base package is cheap to build anyway, that pattern is less valuable.
