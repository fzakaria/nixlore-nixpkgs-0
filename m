From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:12 +0000
Message-ID: <482922.rc2719660411@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660411
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -292,37 +723,52 @@ in
> [...]
>            (if cfg.configFile != null then cfg.configFile else configFile)
>          ];
>  
>          Environment = lib.mapAttrsToList (name: value: "${name}=${value}") (
>            cfg.environment
>            // lib.optionalAttrs (!cfg.disableTerminals) {
> -            PATH = "/run/current-system/sw/bin:/run/wrappers/bin";
> +            PATH = "$PATH:/run/current-system/sw/bin:/run/wrappers/bin";

The use of `$PATH` in systemd's `Environment` directive will not work as expected. Systemd does not expand environment variables in the `Environment` directive itself. The `$PATH` will be treated as a literal string rather than expanded to the actual PATH value.

Instead, you should set PATH directly to the desired value without referencing the existing PATH, or use a script-based approach with ExecStartPre. A common pattern is to set PATH to an absolute list of paths like `/run/current-system/sw/bin:/run/wrappers/bin`.
```suggestion
            PATH = "/run/current-system/sw/bin:/run/wrappers/bin";
```
