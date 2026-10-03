From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.monero.rpc.password writes the password into the world-readable Nix store
Date: Sat, 03 Oct 2026 15:51:12 +0000
Message-ID: <560157.c5970764582@nixpkgs.nixlore.dev>
In-Reply-To: <560157@nixpkgs.nixlore.dev>
References: <560157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560157#issuecomment-5970764582
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now read the Automation/AI policy, and I re-ran this myself in a NixOS VM test (runNixOSTest, nixos-unstable, 26.11pre, 3 Oct 2026). With `rpc.password` set directly, the store copy of monero.conf is `-r--r--r--` and user `nobody` can read the password from it. With `rpc.password = "$MONERO_RPC_PASSWORD"` plus `environmentFile`, the store copy holds only the variable name.

So the fix I'd propose is small: say this in `rpc.password`'s description, and use it as the `environmentFile` example instead of `mining.address`. I can open that PR if you'd reopen this.

Disclosure: drafted with help from Claude (Claude Code); I ran the test myself and can answer questions about it.
