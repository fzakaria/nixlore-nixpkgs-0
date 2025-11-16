From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/ringboard: make more resistant against race condition
Date: Sun, 16 Nov 2025 09:09:55 +0000
Message-ID: <462163.c3538438707@nixpkgs.nixlore.dev>
In-Reply-To: <462163@nixpkgs.nixlore.dev>
References: <462163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462163#issuecomment-3538438707
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get ahold of the branch in several ways:
- with github cli: `gh pr checkout 462163`
- with nixpkgs-review: `nixpkgs-review pr 462163`, and then `cd nixpkgs`
- with just git: don't remember exactly, but I know it's possible somehow. I also think github has some fancy PR refs that you could use.

Once you have a copy of the branch, you can run or play around with the test in (at least) the following ways:
- `nix build .#nixosTests.ringboard -L` to just run it
- `nix build .#nixosTests.ringboard.driverInteractive && ./result/bin/test-driver` to play around with the VM(s) and test script interactively
- `nix build .#nixosTests.ringboard.nodes.machine.system.build.toplevel` to inspect the realized nixos derivation (useful if you just want to look at files in `/etc` or something).
