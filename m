From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 00:16:45 +0000
Message-ID: <551178.rc3754392313@nixpkgs.nixlore.dev>
In-Reply-To: <551178.r4901897556@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.r4901897556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754392313
X-GitHub-Login: MattSturgeon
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

Are we testing the `pkgs/config` modules or the `nixos/modules/misc/nixpkgs` module's `config` option? Do they use the same submodule under the hood, these days?

It just feels odd to me that we seem to be testing NixOS from within `pkgs` (`pkgs/test`). It also feels odd that tests in `pkgs/test` don't make it into the `pkgs.test` package set, (even if we set `meta.hydraPlatforms = []` to avoid nixpkgs-review/hydra building it). Or if this is truly a CI-only thing, maybe it should live under `ci/`?

_Ideally_, `pkgs/test` would be responsible for unit-testing `pkgs/config` and if NixOS also needs integration testing, that'd be handled under `nixos/test`.
