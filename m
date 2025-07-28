From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Mon, 28 Jul 2025 09:19:21 +0000
Message-ID: <427723.rc2235516508@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2235516508
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,212 @@
> [...]
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      script =
> +        ''
> +          ${lib.getExe' pkgs.p2pool "p2pool"} \
> +            --data-dir ${cfg.dataDir} \
> +            --rpc-port ${builtins.toString cfg.rpcPort} \
> +            --zmq-port ${builtins.toString cfg.zmqPort} \

```suggestion
            --rpc-port ${toString cfg.rpcPort} \
            --zmq-port ${toString cfg.zmqPort} \
```
