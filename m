From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 03 May 2026 17:50:29 +0000
Message-ID: <482329.rc3178520900@nixpkgs.nixlore.dev>
In-Reply-To: <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3178520900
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

Can't we iterate through the `systemd.services.lasuite-docs.serviceConfig` instead?

I don't know what other reviewers (@mweinelt) think about that tho, but it'll be useful for people who add groups to `SupplementaryGroups` for example to make agenix work easily (like I do). However if nixpkgs does not want to support this, this script looks good to me.
