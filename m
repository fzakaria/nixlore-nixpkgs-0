From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix user service ExecStart when systemService = false
Date: Mon, 13 Apr 2026 20:12:38 +0000
Message-ID: <509705.rc3075546079@nixpkgs.nixlore.dev>
In-Reply-To: <509705.patch.5858d166d057@nixpkgs.nixlore.dev>
References: <509705@nixpkgs.nixlore.dev> <509705.patch.5858d166d057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509705#discussion_r3075546079
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -991,5 +994,12 @@ in
> [...]
>        };
>      };
> +
> +    # When systemService = false, systemd.packages installs the upstream package
> +    # unit into /etc/systemd/user/. That unit has no --config/--data/--gui-address
> +    # flags. Override ExecStart here so the NixOS-evaluated paths are used.
> +    systemd.user.services.syncthing = mkIf (!cfg.systemService) {
> +      serviceConfig.ExecStart = [ "" execStart ];

The PR description mentions the upstream user unit using `ExecStart=/usr/bin/syncthing`, but the nixpkgs syncthing derivation already substitutes `/usr/bin/syncthing` to `$out/bin/syncthing` when installing `etc/linux-systemd/user/syncthing.service` (see `pkgs/applications/networking/syncthing/default.nix`). If the path issue is no longer applicable, consider updating the PR description to focus on the real problem here (missing `--config/--data/--gui-address` flags causing NixOS options to be ignored).
