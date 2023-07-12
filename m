From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Wed, 12 Jul 2023 10:36:38 +0000
Message-ID: <238557.rc1260975672@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1260724246@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1260724246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1260975672
X-GitHub-Login: xaverdh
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

might be github, but to me it still looks like the old code before #237442 (which switched this to always on).
