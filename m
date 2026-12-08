From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: isolate and clean containers with cgroup v2
Date: Tue, 08 Dec 2026 02:42:35 +0000
Message-ID: <595905.c7503842608@nixpkgs.nixlore.dev>
In-Reply-To: <595905@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905#issuecomment-7503842608
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .. the [single-writer rule of cgroups](https://systemd.io/CGROUP_DELEGATION/) is being violated here in the interactive case: ...
> This is irrelevant for `nix-build` as - at least in the case of Lix - the cgroup hierarchy is delegated to the sandbox, so this is legal. However, it isn't for driverInteractive. One easy fix might be to do something along the lines of `systemd-run -p Delegate=yes -- run-nspawn` in the test-driver for the interactive case, but I haven't thought too much about this, so I'd be happy to discuss first if someone has a better idea that doesn't introduce more special-cases.
> 
> Another option might be to allow switching on the `--keep-unit=no` & machined integration of nspawn for interactive, right now it's forcefully turned off since machined and systemd isn't available inside the sandbox. I _think_ that might be the more elegant solution, but not 100% sold on either.

Thanks for the thorough review!
Good call, I was definitely optimizing for nix build. I'll poke around and give your suggestions a try and come back with something nice. And let me know if you have more thoughts.
