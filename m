From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Fri, 01 May 2026 13:39:25 +0000
Message-ID: <482329.rc3173380969@nixpkgs.nixlore.dev>
In-Reply-To: <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3173380969
X-GitHub-Login: Ma27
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

* Use `exec`to replace the bash process with `systemd-run` (and e.g. the exit code is being propagated)
* I think this should use `${lib.getExe' config.systemd.package "systemd-run"}` or something like this
* Should  use `--pipe --pty` instead of `-t` such that it's also working in scripts (systemd is smart enough to decide whether to use --pipe or --pty when both are set)
* Needs `--quiet` to suppress output from systemd (i.e. to not have `Press ^] three times within 1s to disconnect TTY.` - might be bothering when using this in a script).
* Needs `--collect` to remove all transient units of invocations iwth non-zero exit code.

When adding those, please wrap the command over multiple lines.
