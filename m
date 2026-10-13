From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 13 Oct 2026 21:02:01 +0000
Message-ID: <438725.rc4263978682@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4263978682
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,215 @@
> [...]
> +          pkgs.git
> +          pkgs.bash
> +        ]
> +        ++ cfg.extraPackages;
> +        restartTriggers = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +        environment = (lib.mapAttrs (name: _: "%d/${name}") cfg.credentials) // cfg.environment;
> +        serviceConfig = {
> +          StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/atlantis") (baseNameOf cfg.dataDir);

since we're only setting this if the value is exactly equal to `/var/lib/atlantis` maybe just set the value to `"atlantis"` instead of `(baseNameOf cfg.dataDir)` since that value will only ever be `atlantis`.
