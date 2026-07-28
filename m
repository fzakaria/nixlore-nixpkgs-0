From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 28 Jul 2026 04:01:29 +0000
Message-ID: <536721.rc3662669863@nixpkgs.nixlore.dev>
In-Reply-To: <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3662669863
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -282,120 +253,91 @@ in
> [...]
> +    environment.sessionVariables = cfg.envVars;
>  
> -      # Legacy configuration conversion.
> -      nix.settings.sandbox-fallback = false;
> -    })
> -  ];
> +    # Legacy configuration conversion.
> +    nix.settings.sandbox-fallback = false;

We lost this in daemon-less mode.
