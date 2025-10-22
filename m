From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add core library and system detection
Date: Wed, 22 Oct 2025 00:19:08 +0000
Message-ID: <454237.rc2450026748@nixpkgs.nixlore.dev>
In-Reply-To: <454237.patch.ab49e37a022d@nixpkgs.nixlore.dev>
References: <454237@nixpkgs.nixlore.dev> <454237.patch.ab49e37a022d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454237#discussion_r2450026748
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/lib.nix b/nixos/modules/hardware/facter/lib.nix
> @@ -0,0 +1,59 @@
> [...]
> +        ...
> +      }:
> +      assert assertMsg (vendor_name != null) "detail.vendor_name not found in cpu entry";
> +      vendor_name == name
> +    ) cpus;
> +
> +  # Extract all driver_modules from a list of hardware entries
> +  collectDrivers = list: lib.foldl' (lst: value: lst ++ value.driver_modules or [ ]) [ ] list;

```suggestion
  collectDrivers = list: lib.catAttrs "driver_modules" list;
```
