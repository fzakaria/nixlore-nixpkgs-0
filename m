From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 13:54:31 +0000
Message-ID: <483071.rc2721291485@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2721255084@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2721255084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2721291485
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rqbit.nix b/nixos/modules/services/torrent/rqbit.nix
> @@ -0,0 +1,140 @@
> [...]
> +    systemd.services.rqbit = {
> +      description = "rqbit BitTorrent Service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        HOME = stateDir;
> +        RQBIT_HTTP_API_LISTEN_ADDR = "${cfg.http-bind-address}:${toString cfg.http-port}";

Yes that would break ipv4. I've always done it like that https://codeberg.org/m4rc3l/zia/src/branch/main/nixos-modules/zia-server.nix#L62

An ipv6 addr does not include brackets, only a socket addr includes them. So adding them to the httpBindAddress option would be technically wrong. But I've seen it like that already.
