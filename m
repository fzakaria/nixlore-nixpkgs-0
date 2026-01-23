From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 22:52:30 +0000
Message-ID: <483071.rc2723115814@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2723115814
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rqbit.nix b/nixos/modules/services/torrent/rqbit.nix
> @@ -0,0 +1,138 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        HOME = stateDir;
> +        RQBIT_HTTP_API_LISTEN_ADDR = "${
> +          if (lib.hasInfix ":" cfg.httpBindAddress) then "[${cfg.httpBindAddress}]" else cfg.httpBindAddress
> +        }:${toString cfg.httpPort}";

What about renaming the `httpBindAddress` option to `httpHost`, to make it clear for users that they shouldn't put the port there? Then always create the address from host + port.

While unlikely, it's possible to set e.g. `httpPort = 3030` and `httpBindAddress = 127.0.0.1:4040` where the first port is ignored.

```suggestion
        RQBIT_HTTP_API_LISTEN_ADDR = "${cfg.httpBindAddress}:${toString cfg.httpPort}";
```
