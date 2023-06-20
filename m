From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Tue, 20 Jun 2023 13:19:22 +0000
Message-ID: <238557.rc1235257065@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1235257065
X-GitHub-Login: SuperSandro2000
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

Good that I saw that, removed it in #237442 . Someone wants to review that?
