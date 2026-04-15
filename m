From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Wed, 15 Apr 2026 19:39:31 +0000
Message-ID: <510391.rc3088931620@nixpkgs.nixlore.dev>
In-Reply-To: <510391.rc3088910127@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev> <510391.rc3088910127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#discussion_r3088931620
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
> +  };
>    serviceOpts = {
> +    requires = [ "prometheus-node-exporter.socket" ];

Ah, I see you do this in the global exporter machinery already.

These can be removed, systemd automatically pulls the service in if you have a .socket unit with the same name pulled in.
