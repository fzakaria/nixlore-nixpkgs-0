From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Sun, 03 May 2026 20:46:50 +0000
Message-ID: <515498.rc3178745670@nixpkgs.nixlore.dev>
In-Reply-To: <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev> <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#discussion_r3178745670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
> @@ -115,6 +115,24 @@ py.pkgs.buildPythonApplication rec {
> [...]
> +          { };
> +      netbox-napalm-plugin = py.pkgs.callPackage ./plugins/netbox-napalm-plugin.nix { };
> +      netbox-plugin-prometheus-sd = py.pkgs.callPackage ./plugins/netbox-plugin-prometheus-sd.nix { };
> +      netbox-qrcode = py.pkgs.callPackage ./plugins/netbox-qrcode.nix { };
> +      netbox-reorder-rack = py.pkgs.callPackage ./plugins/netbox-reorder-rack.nix { };
> +      netbox-routing = py.pkgs.callPackage ./plugins/netbox-routing.nix { };
> +      netbox-topology-views = py.pkgs.callPackage ./plugins/netbox-topology-views.nix { };
> +    };

How about going for autocalling instead? Requires moving all plugins into a directory with a package.nix instead.

```suggestion
    plugins = recurseIntoAttrs (
      lib.makeExtensible (
        self:
        lib.packagesFromDirectoryRecursive {
          inherit (py.pkgs) callPackage;
          directory = ./plugins;
        }
      )
    );
```
