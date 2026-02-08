From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 08 Feb 2026 01:39:25 +0000
Message-ID: <482329.rc2778364873@nixpkgs.nixlore.dev>
In-Reply-To: <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r2778364873
X-GitHub-Login: mweinelt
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

That looks exceedingly complicated and mangled onto a single line.

Why do we need to enter the namespace of the service which only works at runtime? The manage.py also needs to work when the service is down.
