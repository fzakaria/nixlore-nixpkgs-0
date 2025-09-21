From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Sun, 21 Sep 2025 23:49:02 +0000
Message-ID: <440903.rc2366447769@nixpkgs.nixlore.dev>
In-Reply-To: <440903.rc2366274486@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev> <440903.rc2366274486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#discussion_r2366447769
X-GitHub-Login: h7x4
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

I don't mind changing it to `wait_until_succeeds`, but I reckon this command will always succeed and provide either of the numbers 0, 1 or 2? I suppose I could remove the `sleep` maybe, since we're already waiting for `Package 0` beforehand. I added the sleep initially, thinking it would be an okay way to try to catch more unmanaged IRQs in the failure case where there are too many.

What do you think?
