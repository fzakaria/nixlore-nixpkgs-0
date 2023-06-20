From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Tue, 20 Jun 2023 15:01:38 +0000
Message-ID: <238557.rc1235405312@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235257065@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235257065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1235405312
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -10,119 +10,163 @@ let
> [...]
> +            config.system.installerTools.nixos-enter.package
> +            pkgs.util-linuxMinimal
> +          ];
> +        };
> +      };
> +
> +      nixos-option = {
> +        enable = lib.versionOlder (lib.getVersion config.nix.package) "2.4pre";

Hah, I looked for that PR because I remembered seeing that, but somehow it didn't show up in the search results. I think it's easy to rebase either of them on top of the other, depending on which one gets merged first.

I can look at the other suggestions you made in a bit.
