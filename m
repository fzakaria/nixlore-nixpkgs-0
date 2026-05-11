From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bazarr: replace ExecStart script
Date: Mon, 11 May 2026 06:24:44 +0000
Message-ID: <466063.rc3216721191@nixpkgs.nixlore.dev>
In-Reply-To: <466063.patch.29ccb5ea4a83@nixpkgs.nixlore.dev>
References: <466063@nixpkgs.nixlore.dev> <466063.patch.29ccb5ea4a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466063#discussion_r3216721191
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -62,12 +62,7 @@ in
> [...]
>          SyslogIdentifier = "bazarr";
> -        ExecStart = pkgs.writeShellScript "start-bazarr" ''
> -          ${cfg.package}/bin/bazarr \
> -            --config '${cfg.dataDir}' \
> -            --port ${toString cfg.listenPort} \
> -            --no-update True
> -        '';
> +        ExecStart = "${lib.getExe cfg.package} --config '${cfg.dataDir}' --port ${toString cfg.listenPort} --no-update True";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --config ${lib.escapeShellArg cfg.dataDir} --port ${toString cfg.listenPort} --no-update True";
```
