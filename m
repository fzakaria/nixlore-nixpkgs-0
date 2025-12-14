From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Sun, 14 Dec 2025 08:14:30 +0000
Message-ID: <470248.rc2616825064@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2616825064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +      example = {
> +        enp1s0.vlan = 1;
> +      };
> +      description = ''
> +        Network interfaces to add to the container.
> +      '';
> +      type = types.attrsOf interfaceType;
> +    };

These options are almost completely duplicated between the qemu and nspawn implementations.

It may be beneficial to factor those out into a common module.
Maybe this is far-fetched, but it may bring us closer to being able to run an nspawn container with `nixos-rebuild build-vm`, which adds the qemu module. (Duplicate option declarations with unmergeable attrs like `description` cause errors, whereas duplicate imports are anticipated and fully supported by the module system.)
More realistically, less duplication is probably a good thing.
