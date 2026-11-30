From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 13:50:57 +0000
Message-ID: <552103.rc4740090783@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4740090783
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,449 @@
> [...]
> +            let
> +              env = lib.optionalString cfg.admin.enable "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`systemd-creds cat ${lib.escapeShellArg cfg.admin.username}`";
> +              cmd = "${lib.getExe cfg.package} --config=${configFile}";
> +            in
> +            if since0_16 && cfg.admin.enable then
> +              "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg "${env} ${cmd}"}"
> +            else
> +              cmd;

```suggestion
          ExecStart =
            let
              env = lib.optionalString cfg.admin.enable "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`systemd-creds cat ${lib.escapeShellArg cfg.admin.username}`";
              cmd = "${lib.getExe cfg.package} --config=${configFile}";
            in
            if since0_16 && cfg.admin.enable then
              "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg "${env} ${cmd}"}"
            else
              cmd;
          ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
```
