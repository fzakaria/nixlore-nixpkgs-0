From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 00:24:15 +0000
Message-ID: <483071.rc2723260575@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2723115814@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2723115814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2723260575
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

Oops I didn't notice the square brackets. In that case, why are we not using `"[${cfg.httpBindAddress}]:${cfg.httpPort}"`?
Edit: never mind, now I misread the starting and ending curly brackets, I see it gets port in both cases.
