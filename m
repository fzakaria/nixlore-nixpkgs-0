From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Fri, 01 May 2026 15:20:10 +0000
Message-ID: <482329.rc3173767883@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3173380969@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3173380969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3173767883
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -76,6 +76,16 @@ let
> [...]
> +  # Convert environment variables to be used as systemd-run arguments
> +  envArgs = lib.concatStringsSep " " (
> +    lib.mapAttrsToList (name: value: "-E \"${name}=${value}\"") pythonEnvironment
> +  );
> +
> +  # Easier usage of django manage.py stuff
> +  manage = pkgs.writeShellScriptBin "lasuite-docs-manage" ''
> +    systemd-run -p User=${commonServiceConfig.User} -p StateDirectory=${commonServiceConfig.StateDirectory} -p DynamicUser=yes ${envArgs} --working-directory=${commonServiceConfig.WorkingDirectory} -t ${lib.getExe cfg.backendPackage} "$@"

Done.
