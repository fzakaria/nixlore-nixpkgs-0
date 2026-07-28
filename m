From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 12:13:13 +0000
Message-ID: <508608.rc3665381017@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3608237705@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3608237705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3665381017
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -47,6 +56,54 @@ let
> [...]
> +  ];
> +  needsSubIdBind = !cfg.static && cfg.passwordFilesLocation != "/etc";
> +
> +  # Refresh the /etc/sub{u,g}id bind mounts gaplessly. The existing bind
> +  # points at a now-deleted inode after userborn's atomic rename, so move a
> +  # fresh bind beneath it and pop the stale one off the top, mirroring how
> +  # the /etc overlay remount swaps in a new generation.
> +  refreshSubIdBinds = pkgs.writeShellApplication {

Changed to use mount units.
