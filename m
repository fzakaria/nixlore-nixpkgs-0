From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Sun, 21 Sep 2025 13:43:08 +0000
Message-ID: <440903.rc2366237070@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2353154518@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2353154518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2366237070
X-GitHub-Login: h7x4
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

I updated the assertion to test `<= 2`
