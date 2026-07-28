From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 12:17:22 +0000
Message-ID: <508608.rc3665406749@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653424976@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653424976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3665406749
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -87,6 +114,24 @@ in
> [...]
> +
> +        The subid files are an exception: `newuidmap` rejects symlinks, so they
> +        are bind-mounted into `/etc` (or generated at build time when `/etc` is
> +        immutable) instead of being symlinked.
> +      '';
> +    };
> +
> +    importLegacyState = lib.mkOption {

Well, the authorative state is the one in /var/lib. For instance, on impermanence/preservation style systems, /etc/subuid will typically not survive a reboot and needs to be recreated from the state in /var/lib. So when a user with such a setup switches to userborn using `nixos-rebuild boot` and reboots, they will lose the state.

Also it would still need a migration service in case `passwordFilesLocation` is set to something other than `/etc`.
