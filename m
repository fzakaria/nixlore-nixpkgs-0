From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: init module
Date: Fri, 31 Oct 2025 00:43:33 +0000
Message-ID: <453406.rc2479874315@nixpkgs.nixlore.dev>
In-Reply-To: <453406.rc2479765780@nixpkgs.nixlore.dev>
References: <453406@nixpkgs.nixlore.dev> <453406.rc2479765780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453406#discussion_r2479874315
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "full";
> +        ProtectHome = true;
> +      };
> +    };
> +  };

Hi @SuperSandro2000 , thanks for the review!
Quick question about the virtualisation.docker.enable placement: placing it outside the config block would enable Docker unconditionally, even when services.komodo-periphery.enable = false.
Should it be inside the config = lib.mkIf cfg.enable { ... } block instead? That way Docker only gets enabled when the service is actually used.
```
config = lib.mkIf cfg.enable {
  virtualisation.docker.enable = true;
  # ... rest of config
};
```
Let me know if I misunderstood your suggestion!
