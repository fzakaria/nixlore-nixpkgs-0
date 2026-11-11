From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Wed, 11 Nov 2026 16:57:05 +0000
Message-ID: <582670.rc4540789047@nixpkgs.nixlore.dev>
In-Reply-To: <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4540789047
X-GitHub-Login: nikstur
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

Instead of introducing another activation script, I think we should move all of this in the binsh script.
