From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 13:51:17 +0000
Message-ID: <483071.rc2721278530@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2721255084@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2721255084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2721278530
X-GitHub-Login: CodedNil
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

If i do RQBIT_HTTP_API_LISTEN_ADDR = "[${cfg.httpBindAddress}]:${toString cfg.httpPort}"; wouldnt that break for ipv4? I thought for ipv6 you'd include the square brackets in the address config? Is there a better way?
