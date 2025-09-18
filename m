From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Thu, 18 Sep 2025 14:37:25 +0000
Message-ID: <440903.rc2359650433@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2353154518@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2353154518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2359650433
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

I played around with this a bit:

```python
machine.wait_for_unit("irqbalance.service")

machine.wait_until_succeeds("journalctl -u irqbalance.service --grep='Package 0'")
    
# machine.sleep(1)

unmanaged_irq_count = machine.succeed("journalctl -u irqbalance.service -o cat --grep 'affinity is now unmanaged' | sort -u | wc -l")
assert int(unmanaged_irq_count) == 2
```

Unfortunately, it fails every 1/5 times or something, where `unmanaged_irq_count` ends up as `1`. I tried having it sleep to make it more stable, but it yet seems to fail every now and then.

We *could* assert `int(unmanaged_irq_count) in [1, 2]`, but I'm not entirely convinced that it's a good idea.

What do you think?
