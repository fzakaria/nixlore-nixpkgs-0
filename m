From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 19:23:18 +0000
Message-ID: <535307.rc3477080359@nixpkgs.nixlore.dev>
In-Reply-To: <535307.rc3476017857@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.rc3476017857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3477080359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +    '';
> +  });
> +
> +  artisanWrapped = pkgs.writeShellScriptBin "artisan" ''
> +    cd ${datadir}
> +    sudo=exec
> +    if [[ "$USER" != ${user} ]]; then
> +      sudo='exec ${pkgs.sudo}/bin/sudo /run/wrappers/bin/sudo -u ${user}'

Take a look at the pretix/pretalx wrappers. No suid required, runuser from util-linux, only works from root into the target user.

```nix

  pretalxManageWrapper = pkgs.writeShellApplication {
    name = "pretalx-manage";
    runtimeInputs = with pkgs; [
      util-linux
    ];
    text = ''
      cd ${cfg.settings.filesystem.data}
      set -a
      ${lib.concatMapStringsSep "\n" (file: ''
        . ${lib.escapeShellArg file}
      '') cfg.environmentFiles}
      set +a
      export PRETALX_CONFIG_FILE=${configFile}
      exec runuser ${
        lib.cli.toCommandLineShellGNU { } {
          inherit (cfg) user;
          preserve-environment = true;
        }
      } -- ${lib.getExe' pythonEnv "pretalx-manage"} "$@"
    '';
    excludeShellChecks = [
      # Not following: /run/agenix/pretalx-env was not specified as input
      "SC1091"
    ];
  };
```
