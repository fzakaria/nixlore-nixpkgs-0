From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Tue, 05 May 2026 05:17:04 +0000
Message-ID: <510895.rc3186179115@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3183579192@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3183579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3186179115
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

Okay, I have no objections to hardening, but hardening will break stuff by accident. I’m curious where you got these settings from — just hope nothing ends up breaking.
