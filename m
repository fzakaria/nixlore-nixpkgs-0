From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 05:37:04 +0000
Message-ID: <551178.rc3755475989@nixpkgs.nixlore.dev>
In-Reply-To: <551178.rc3754392313@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.rc3754392313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3755475989
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
> @@ -0,0 +1,359 @@
> [...]
> +            device = "/dev/sda1";
> +            fsType = "ext4";
> +          };
> +          boot.loader.grub.devices = [ "/dev/sda" ];
> +        }
> +      ]
> +      ++ modules;
> +    };

> Are we testing the `pkgs/config` modules or the `nixos/modules/misc/nixpkgs` module's `config` option? Do they use the same submodule under the hood, these days?

Added this sentence to the description for clarity.

We tried converting the merge logic for nixpkgs config 3 times and had to revert each of them due to subtle failures not caught by ci.

So; Yes the goal is to unify those.
Tests should probably live in the ci folder? Since it targets both? nixpkgs config via nixos and nixpkgs via top-level.
