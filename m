From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Sun, 09 Aug 2026 23:22:23 +0000
Message-ID: <453642.rc3745640474@nixpkgs.nixlore.dev>
In-Reply-To: <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r3745640474
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -1,104 +1,101 @@
> [...]
>      ];
>  
> -    systemd.services.nix-gc = lib.mkIf config.nix.enable {
> +    systemd.services.nix-gc = {
>        description = "Nix Garbage Collector";
> -      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
> +      # No point in this if the nix daemon (and thus the nix store) is outside
> +      unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";

Copied from https://github.com/NixOS/nixpkgs/blob/4a35562e4a2aeae65478925b45354de0d850296b/nixos/modules/services/misc/nix-optimise.nix#L71
