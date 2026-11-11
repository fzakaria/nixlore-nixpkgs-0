From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Wed, 11 Nov 2026 21:28:18 +0000
Message-ID: <548454.rc4543384647@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4536579547@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4536579547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4543384647
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,125 @@
> [...]
> +        Useful for secrets.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.omniroute.settings.DATA_DIR = dataDir;
> +

This won't easily work. The service runs as dynamic user and the user shell won't have the `DATA_DIR` set. Hence one would need a wrapper to make the CLI work.
I'm running the service without CLI and just manage it over the web UI.
