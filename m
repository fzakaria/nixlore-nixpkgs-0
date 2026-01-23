From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 15:57:51 +0000
Message-ID: <483071.rc2721813005@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2721813005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rqbit.nix b/nixos/modules/services/torrent/rqbit.nix
> @@ -0,0 +1,140 @@
> [...]
> +        RQBIT_HTTP_API_LISTEN_ADDR = "${
> +          if (lib.hasInfix ":" cfg.httpBindAddress) then "[${cfg.httpBindAddress}]" else cfg.httpBindAddress
> +        }:${toString cfg.httpPort}";
> +        RQBIT_SESSION_PERSISTENCE_LOCATION = stateDir;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/rqbit server start ${toString cfg.downloadDir}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} server start ${cfg.downloadDir}";
```
