From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Thu, 12 Mar 2026 20:19:41 +0000
Message-ID: <482329.rc2927154130@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc2778364873@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc2778364873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r2927154130
X-GitHub-Login: Ma27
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

> which is maybe not possible with DynamicUser on the service so that might need to be turned off also.

I mean, you can still do `systemd-run -p StateDirectory=lasuite-docs -p DynamicUser` to get the same dynamic user as both units.
