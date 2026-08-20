From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:49:27 +0000
Message-ID: <550245.rc3824842788@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824842788
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -130,11 +192,10 @@ in
> [...]
>          HOME = stateDir;
>        }
> -      // lib.optionalAttrs cfg.usePing { ESPHOME_DASHBOARD_USE_PING = "true"; }
>        // cfg.environment;
>  
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/esphome dashboard ${esphomeParams} ${stateDir}";
> +        ExecStart = "${lib.getExe cfg.package} ${lib.concatStringsSep " " esphomeParams} ${stateDir}";

This seems somewhat likely to break, see also https://nixos.org/manual/nixos/unstable/#sec-writing-modules:~:text=Care%20must,explicitly

Would be better to make use of `utils.escapeSystemdExecArgs` here: https://nixos.org/manual/nixos/unstable/#exec-escaping-example
