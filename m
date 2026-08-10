From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Mon, 10 Aug 2026 00:11:10 +0000
Message-ID: <453642.rc3745769211@nixpkgs.nixlore.dev>
In-Reply-To: <453642.rc3745640474@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.rc3745640474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r3745769211
X-GitHub-Login: Skyb0rg007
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

That other module uses `automatic` instead of `enable`; should that be changed too?

Also, may want to consider making this `AssertPathIsReadWrite` to treat this as a unit failure (rather than silently ignoring it), since we do have the nix assertion.
