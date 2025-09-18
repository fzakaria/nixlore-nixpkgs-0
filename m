From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Thu, 18 Sep 2025 02:08:42 +0000
Message-ID: <440903.rc2357307566@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2353154518@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2353154518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2357307566
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/irqbalance.nix b/nixos/tests/irqbalance.nix
> @@ -0,0 +1,22 @@
> [...]
> +        ""
> +        "${lib.getExe config.services.irqbalance.package} --journal --debug"
> +      ];
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("irqbalance.service")
> +    machine.wait_until_succeeds("journalctl -u irqbalance.service --grep='Package 0'")

Alternatively, can we count the number of unmanaged IRQs? The specific numbers is not stable, but the total count seems is. This way we know no more new IRQs being unmanaged.
