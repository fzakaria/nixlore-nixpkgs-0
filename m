From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 00:30:44 +0000
Message-ID: <483071.rc2723277012@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2723115814@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2723115814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2723277012
X-GitHub-Login: CodedNil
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

If you mean without the if, wouldn't that then put brackets around ipv4 host addresses which wouldn't work I think?
