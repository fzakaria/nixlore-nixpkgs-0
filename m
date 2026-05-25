From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Mon, 25 May 2026 05:59:51 +0000
Message-ID: <509610.rc3296321521@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295202948@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295202948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3296321521
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +    enable = lib.mkEnableOption "autokuma";
> +    package = lib.mkPackageOption pkgs "autokuma" { };
> +
> +    localUptimeKuma = lib.mkOption {
> +      description = "use local uptime-kuma.service as After; set automatically if service.uptime-kuma.enable";
> +      type = lib.types.bool;
> +      default = false;
> +    };

and disabling the feature if someone wants by `systemd.services.autokuma.serviceConfig.After = lib.mkForce []`?
