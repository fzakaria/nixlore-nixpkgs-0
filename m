From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix user service ExecStart when systemService = false
Date: Mon, 13 Apr 2026 20:12:38 +0000
Message-ID: <509705.rc3075546043@nixpkgs.nixlore.dev>
In-Reply-To: <509705.patch.5858d166d057@nixpkgs.nixlore.dev>
References: <509705@nixpkgs.nixlore.dev> <509705.patch.5858d166d057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509705#discussion_r3075546043
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -991,5 +994,12 @@ in
> [...]
>      };
> +
> +    # When systemService = false, systemd.packages installs the upstream package
> +    # unit into /etc/systemd/user/. That unit has no --config/--data/--gui-address
> +    # flags. Override ExecStart here so the NixOS-evaluated paths are used.
> +    systemd.user.services.syncthing = mkIf (!cfg.systemService) {
> +      serviceConfig.ExecStart = [ "" execStart ];
> +    };

Add a NixOS test covering `services.syncthing.systemService = false` to ensure the generated user unit override actually sets `ExecStart` to the Nix store binary and includes the `--config/--data/--gui-address` flags derived from the module options (e.g., by asserting on `/etc/systemd/user/syncthing.service.d/overrides.conf`). Existing syncthing tests only exercise the system service path, so this regression fix currently isn’t protected.
