From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Sat, 03 Jan 2026 14:10:45 +0000
Message-ID: <476593.rc2658942535@nixpkgs.nixlore.dev>
In-Reply-To: <476593@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2658942535
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cygwin/cygwin-system.nix b/nixos/maintainers/scripts/cygwin/cygwin-system.nix
> @@ -0,0 +1,48 @@
> [...]
> +        openssh
> +        rsync
> +        curl
> +        config.nix.package
> +      ];
> +    environment.defaultPackages = lib.mkForce [ ];
> +
> +    nixpkgs.buildPlatform = lib.mkDefault builtins.currentSystem;

This feels like the wrong place for this platform stuff, and I'm not sure if the `currentSystem` default here is a good idea
