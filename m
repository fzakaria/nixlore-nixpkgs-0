From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sun, 15 Nov 2026 15:26:57 +0000
Message-ID: <582670.rc4579000071@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4540789047@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4540789047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4579000071
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -270,10 +270,25 @@ in
> [...]
> +      # otherwise systemd taints the system with unmerged-usr.
> +      mkdir -p /usr/bin
> +      chmod 0755 /usr/bin
> +      ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
> +      mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
> +    '';
> +
> +    system.activationScripts.bin = lib.stringAfter [ "binsh" ] ''

This was because envfs wants to disable the `binsh` activation script, but we don't want the bin symlink part to also be disabled. Instead I added two new options now to control whether `/bin/sh` and `/usr/bin/env` are created, which is nicer than overriding such internal things anyway.
