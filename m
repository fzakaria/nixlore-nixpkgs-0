From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Wed, 17 Sep 2025 15:17:36 +0000
Message-ID: <440903.rc2355883992@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2353154518@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2353154518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2355883992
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

I'm not sure of anything more. Enabling the debug output gives this log, where the last status message seems to be the best declaration of "ready" as we can get.

journald logs
```
irqbalance[660]: Cannot change IRQ 43 affinity: Permission denied
irqbalance[660]: IRQ 43 affinity is now unmanaged
irqbalance[660]: This machine seems not NUMA capable.
irqbalance[660]: Prevent irq assignment to these isolated CPUs: 00000000
irqbalance[660]: Prevent irq assignment to these adaptive-ticks CPUs: 00000000
irqbalance[660]: Banned CPUs: 00000000
irqbalance[660]: Package 0:  numa_node -1 cpu mask is 00000003 (load 0)
irqbalance[660]: ........Cache domain 0:  numa_node is -1 cpu mask is 00000002  (load 0)
irqbalance[660]: ................CPU number 1  numa_node is -1 (load 0)
irqbalance[660]: ........Cache domain 1:  numa_node is -1 cpu mask is 00000001  (load 0)
irqbalance[660]: ................CPU number 0  numa_node is -1 (load 0)
irqbalance[660]: Adding IRQ 43 to database
irqbalance[660]: Adding IRQ 44 to database
irqbalance[660]: Adding IRQ 42 to database
irqbalance[660]: Adding IRQ 11 to database
irqbalance[660]: Adding IRQ 25 to database
irqbalance[660]: Adding IRQ 24 to database
irqbalance[660]: Adding IRQ 35 to database
irqbalance[660]: Adding IRQ 34 to database
irqbalance[660]: Adding IRQ 28 to database
irqbalance[660]: Adding IRQ 29 to database
irqbalance[660]: Adding IRQ 9 to database
irqbalance[660]: Adding IRQ 38 to database
irqbalance[660]: Adding IRQ 36 to database
irqbalance[660]: Adding IRQ 37 to database
irqbalance[660]: Adding IRQ 33 to database
irqbalance[660]: Adding IRQ 32 to database
irqbalance[660]: Adding IRQ 26 to database
irqbalance[660]: Adding IRQ 27 to database
irqbalance[660]: Adding IRQ 41 to database
irqbalance[660]: Adding IRQ 40 to database
irqbalance[660]: Adding IRQ 39 to database
irqbalance[660]: Adding IRQ 31 to database
irqbalance[660]: Adding IRQ 30 to database
irqbalance[660]: Adding IRQ 45 to database
irqbalance[660]: Adding IRQ 46 to database
irqbalance[660]: Adding IRQ 0 to database
irqbalance[660]: Adding IRQ 1 to database
irqbalance[660]: Adding IRQ 4 to database
irqbalance[660]: Adding IRQ 6 to database
irqbalance[660]: Adding IRQ 7 to database
irqbalance[660]: Adding IRQ 8 to database
irqbalance[660]: Adding IRQ 12 to database
irqbalance[660]: Adding IRQ 14 to database
irqbalance[660]: Adding IRQ 15 to database
irqbalance[660]: NUMA NODE NUMBER: -1
irqbalance[660]: Cannot change IRQ 44 affinity: Permission denied
irqbalance[660]: LOCAL CPU MASK: ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff,ffffffff
irqbalance[660]: -----------------------------------------------------------------------------
irqbalance[660]: Cannot change IRQ 43 affinity: Permission denied
irqbalance[660]: IRQ 43 affinity is now unmanaged
irqbalance[660]: Cannot change IRQ 44 affinity: Permission denied
irqbalance[660]: IRQ 44 affinity is now unmanaged
irqbalance[660]: Package 0:  numa_node -1 cpu mask is 00000003 (load 34)
irqbalance[660]: ........Cache domain 0:  numa_node is -1 cpu mask is 00000002  (load 7)
irqbalance[660]: ................CPU number 1  numa_node is -1 (load 5)
irqbalance[660]: ..................Interrupt 39 node_num is -1 (ethernet/0:0)
irqbalance[660]: ..................Interrupt 41 node_num is -1 (ethernet/0:7)
irqbalance[660]: ..................Interrupt 36 node_num is -1 (ethernet/0:0)
irqbalance[660]: ..................Interrupt 42 node_num is -1 (storage/0:0)
irqbalance[660]: ..................Interrupt 43 node_num is -1 (storage/0:12)
irqbalance[660]: ..........Interrupt 45 node_num is -1 (legacy/0:0)
irqbalance[660]: ..........Interrupt 11 node_num is -1 (legacy/0:0)
irqbalance[660]: IRQ 44 affinity is now unmanaged
irqbalance[660]: ........Cache domain 1:  numa_node is -1 cpu mask is 00000001  (load 6)
irqbalance[660]: ................CPU number 0  numa_node is -1 (load 4)
irqbalance[660]: ..................Interrupt 40 node_num is -1 (ethernet/0:0)
irqbalance[660]: ..................Interrupt 37 node_num is -1 (ethernet/0:3)
irqbalance[660]: ..................Interrupt 38 node_num is -1 (ethernet/0:17)
irqbalance[660]: ..................Interrupt 44 node_num is -1 (storage/0:2)
irqbalance[660]: ..........Interrupt 46 node_num is -1 (legacy/0:0)
irqbalance[660]: ..........Interrupt 9 node_num is -1 (legacy/0:0)
irqbalance[660]: ..Interrupt 30 node_num is -1 (other/0:0)
irqbalance[660]: ..Interrupt 31 node_num is -1 (other/0:6115)
irqbalance[660]: ..Interrupt 27 node_num is -1 (other/0:27)
irqbalance[660]: ..Interrupt 26 node_num is -1 (other/0:0)
irqbalance[660]: ..Interrupt 32 node_num is -1 (other/0:0)
```
Without the debug flag, only this is logged, so that's even more a no-go.
```
irqbalance[660]: Cannot change IRQ 31 affinity: Permission denied
irqbalance[660]: IRQ 31 affinity is now unmanaged
irqbalance[660]: Cannot change IRQ 32 affinity: Permission denied
irqbalance[660]: IRQ 32 affinity is now unmanaged
```
