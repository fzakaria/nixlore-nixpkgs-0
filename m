From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 08 Aug 2025 11:55:53 +0000
Message-ID: <427723.rc2262755755@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2262755755
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,248 @@
> [...]
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        ${lib.getExe pkgs.p2pool} \
> +          --data-dir ${cfg.dataDir} \
> +          --rpc-port ${toString cfg.rpcPort} \
> +          --zmq-port ${toString cfg.zmqPort} \
> +          --host ${cfg.host} \

extraArgs would be useful since there's a lot of options
