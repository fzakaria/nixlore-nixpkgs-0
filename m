From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Mon, 05 Oct 2026 17:20:13 +0000
Message-ID: <533027.rc4186775032@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r4186775032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,166 @@
> [...]
> +      socketConfig.ListenStream = toListenStream (cfg.settings.server.listen or "");
> +    };
> +
> +    systemd.services.ncro = {
> +      description = "Nix Cache Route Optimizer";
> +      wantedBy = [ "multi-user.target" ];
> +      after = if cfg.socketActivation then [ "ncro.socket" ] else [ "network.target" ];
> +      requires = lib.optionals cfg.socketActivation [ "ncro.socket" ];

```suggestion
      requires = lib.mkIf cfg.socketActivation [ "ncro.socket" ];
```
