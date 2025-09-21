From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Sun, 21 Sep 2025 15:20:57 +0000
Message-ID: <440903.rc2366274486@nixpkgs.nixlore.dev>
In-Reply-To: <440903.patch.4d63ee76205d@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.patch.4d63ee76205d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2366274486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/irqbalance.nix b/nixos/tests/irqbalance.nix
> @@ -0,0 +1,31 @@
> [...]
> +  testScript = ''
> +    machine.wait_for_unit("irqbalance.service")
> +
> +    machine.wait_until_succeeds("journalctl -u irqbalance.service --grep='Package 0'")
> +
> +    machine.sleep(5)
> +
> +    unmanaged_irq_count = machine.succeed("journalctl -u irqbalance.service -o cat --grep 'affinity is now unmanaged' | sort -u | wc -l")

I'd argue that it'd make more sense to use `machine.wait_until_succeeds` here. `sleep` is super error-prone, especially on build infra.
