From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Fri, 19 Sep 2025 02:03:54 +0000
Message-ID: <440903.rc2361531658@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2353154518@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2353154518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2361531658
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

The service stays running, and from my existing logs there isn't a good indicator that the daemon has processed all currently available IRQs on the system, so checking after delay is probably the best we can do for now. Though I'd assert on a simple `<= 2` upper bound, since if there is 0 unmanaged IRQ we should not fail.

As a first implementation I think it is good enough. We can add more test cases if we encountered other types of error.
