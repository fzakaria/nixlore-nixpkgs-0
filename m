From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Tue, 05 May 2026 10:33:47 +0000
Message-ID: <510895.rc3187748058@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3183579192@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3183579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3187748058
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,191 @@
> [...]
> +          "~@swap"
> +        ];
> +        DevicePolicy = "closed";
> +      };
> +    };
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.configDir} 0755 root root - -"
> +    ];

Maybe you can use [shh](https://github.com/desbma/shh) to get hardening options.

- https://github.com/NixOS/nixpkgs/commit/5d67f1fa0e7dfbfb0a6937138ccbf99c163f75a8
