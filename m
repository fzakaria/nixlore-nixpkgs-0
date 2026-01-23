From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 13:44:05 +0000
Message-ID: <483071.rc2721250498@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2721250498
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rqbit.nix b/nixos/modules/services/torrent/rqbit.nix
> @@ -0,0 +1,140 @@
> [...]
> +        RQBIT_HTTP_API_LISTEN_ADDR = "${cfg.http-bind-address}:${toString cfg.http-port}";
> +        RQBIT_SESSION_PERSISTENCE_LOCATION = stateDir;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/rqbit server start ${
> +          if cfg.download-dir == null then defaultDownloadDir else toString cfg.download-dir
> +        }";

```suggestion
        ExecStart = "${cfg.package}/bin/rqbit server start ${toString cfg.download-dir}";
```
