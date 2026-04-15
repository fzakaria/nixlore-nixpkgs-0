From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Wed, 15 Apr 2026 19:37:05 +0000
Message-ID: <510391.rc3088918299@nixpkgs.nixlore.dev>
In-Reply-To: <510391.patch.6a7bcd4fbb29@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev> <510391.patch.6a7bcd4fbb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#discussion_r3088918299
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
> @@ -39,15 +39,20 @@ in
>        '';
>      };
>    };
> +  socketOpts = {
> +    socketConfig.ListenStream = "${cfg.listenAddress}:${toString cfg.port}";

We should add another option to the module to set the entire right value, if you want to configure listening on a Unix domain socket.
