From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 03 May 2026 18:28:16 +0000
Message-ID: <482329.rc3178566161@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3178520900@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3178520900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3178566161
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -76,6 +77,20 @@ let
> [...]
> +  envArgs = lib.concatStringsSep " " (
> +    lib.mapAttrsToList (name: value: "-E \"${name}=${escapeShellArg value}\"") pythonEnvironment
> +  );
> +
> +  # Easier usage of django manage.py stuff
> +  manage = pkgs.writeShellScriptBin "lasuite-docs-manage" ''
> +    exec ${lib.getExe' config.systemd.package "systemd-run"} \
> +      -p User=${commonServiceConfig.User} -p DynamicUser=yes \

Why not `concatMapAttrsStringSep " " (key: val: "-p ${key}=${val}') config.systemd.services.lasuite-docs.serviceConfig`? Maybe also filtering some keys.
Also, I don't have a strong opinion on this, this was just an idea, so if it's not possible/too difficult to make it work, you can resolve this comment :)
