From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Sun, 23 Aug 2026 23:35:22 +0000
Message-ID: <469112.rc3839900968@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc3839733150@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc3839733150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3839900968
X-GitHub-Login: usovalx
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

It's a global option - runs shellChecks on all scripts that nixos generates during system build.
We shouldn't toggle global flags from package module.
