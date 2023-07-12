From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Wed, 12 Jul 2023 10:41:12 +0000
Message-ID: <238557.rc1260980895@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1260724246@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1260724246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1260980895
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -10,238 +10,292 @@ let
> [...]
> +              config.system.installerTools.tools.nixos-enter.package
> +              pkgs.util-linuxMinimal
> +            ];
> +          };
> +        };
> +
> +        nixos-option = {
> +          enable = lib.versionOlder (lib.getVersion config.nix.package) "2.4pre";

Hmm, weird, I could have sworn that I made the change during the rebase. I fixed it now in any case, thanks for the heads up!
