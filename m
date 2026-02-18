From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 18 Feb 2026 11:06:40 +0000
Message-ID: <478109.c3920179771@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3920179771
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 8c2a555 runs each machine in its own thread, waiting for containers to send their READY=1 messages

Cool!
I'll make sure to take a look in the next few days.

> I set nix.package = pkgs.lix but I nix-build -A nixosTests.nixos-test-driver.containers --option sandbox-paths '/dev/net' returns successfully.

So, the exact error I had above was from Lix 2.95.0pre20260207_b983c15. However, I can also reproduce this with 2.93.3 (`lixPackageSets.stable.lix` from 25.11):

```
(finished: cleanup, in 0.03 seconds)
Container c1 terminated by signal KILL.
Container c12 terminated by signal KILL.
Container c2 terminated by signal KILL.
error: builder for '/nix/store/qrfjzgp93rm8rqr6yzmlp3d21iml9r0c-vm-test-run-containers.drv' failed with exit code 1
```

I haven't even added the `--option sandbox-paths '/dev/net'`, rest of the command is equivalent to your's (and `--builders ''` so I have only one Lix installation to care about here).

Relevant excerpt from `nix.conf`:

```
auto-allocate-uids = true
experimental-features = nix-command flakes auto-allocate-uids cgroups
use-cgroups = true
extra-sandbox-paths = 
system-features = nixos-test benchmark big-parallel kvm big-parallel builtin nixos-test local kvm benchmark uid-range
require-sigs = true
sandbox = true
sandbox-fallback = false
```

I may try to build this against my dev checkout of Lix and see if I can move forward with a bit of debugging. May take until this weekend though.
