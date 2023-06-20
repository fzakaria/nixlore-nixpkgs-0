From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Tue, 20 Jun 2023 13:16:47 +0000
Message-ID: <238557.rc1235253789@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1235253789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -228,19 +272,12 @@ in
> [...]
> -
> -    system.build = {
> -      inherit nixos-install nixos-generate-config nixos-option nixos-rebuild nixos-enter;
> -    };
> +      lib.attrValues (lib.mapAttrs (_: tool: tool.package) installerTools);
> +
> +    documentation.man.man-db.skipPackages =
> +      lib.mkIf (installerTools ? nixos-version) [ config.system.installerTools.nixos-version.package ];

```suggestion
    documentation.man.man-db.skipPackages = lib.mkIf (installerTools ? nixos-version) [ config.system.installerTools.nixos-version.package ];
```
nit
