From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Sun, 23 Aug 2026 22:12:08 +0000
Message-ID: <469112.rc3839733150@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3839733150
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
> @@ -0,0 +1,31 @@
> [...]
> +      usovalx
> +    ];
> +  };
> +
> +  containers.machine =
> +    { config, pkgs, ... }:
> +    {
> +      systemd.enableStrictShellChecks = true;

Instead of enabling it here, if you already know it's good you can probably just set `enableStrictShellChecks` directly in the module
