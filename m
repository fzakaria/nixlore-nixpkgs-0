From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 11:19:49 +0000
Message-ID: <427952.rc2284935442@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2284935442
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,139 @@
> [...]
> +    # Alternatively, you could set owner here if needed:
> +    # environment.etc."arm/config/arm.yaml".owner = "arm"; etc.)
> +
> +    # Include udev rules for optical drive auto-detection:contentReference[oaicite:12]{index=12}
> +    services.udev.packages = [ cfg.package ];
> +
> +    # Ensure required external programs are installed in PATH
> +    environment.systemPackages =

These should probably be in `systemd.services.armui.path` rather than be installed globally.
