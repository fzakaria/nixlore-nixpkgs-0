From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sun, 27 Sep 2026 18:48:22 +0000
Message-ID: <550245.rc4116506978@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824842788@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824842788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4116506978
X-GitHub-Login: hesiod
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

Thanks, good point, should be fixed now
