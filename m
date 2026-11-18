From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 15:12:20 +0000
Message-ID: <587981.rc4616206709@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4615025034@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4615025034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4616206709
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
> @@ -0,0 +1,144 @@
> [...]
> +          "~@resources"
> +        ];
> +        NoNewPrivileges = true;
> +        CapabilityBoundingSet = [ "" ];
> +      };
> +    };
> +
> +    services.logrotate.settings = lib.mkIf cfg.logrotate.enable {

I was mirroring [upstream](https://github.com/playit-cloud/playit-agent/blob/bddcbed5e31e697f3b5793dedc05e934faaf6207/linux/playit.service), but it turns out that if `--log-path` is absent, `playitd` will just print to stdout.
