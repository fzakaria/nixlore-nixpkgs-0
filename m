From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 08 Feb 2026 16:12:19 +0000
Message-ID: <482329.rc2779460840@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc2778364873@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc2778364873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r2779460840
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -76,6 +76,11 @@ let
>      SystemCallArchitectures = "native";
>      UMask = "0077";
>    };
> +
> +  # Easier usage of django manage.py stuff
> +  manage = pkgs.writeShellScript "manage" ''
> +    ${lib.getExe' pkgs.util-linux "nsenter"} -t "$(${lib.getExe' config.systemd.package "systemctl"} show -p MainPID lasuite-docs --value)" -a --wdns=${commonServiceConfig.WorkingDirectory} -e -S follow -G follow ${lib.getExe cfg.backendPackage} "$@"
> +  '';

I guess if we wanted to do it without this, we would need a script that has all the environment variables given to docs, and it would need file permissions, which is maybe not possible with DynamicUser on the service so that might need to be turned off also.
