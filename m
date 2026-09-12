From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Sat, 12 Sep 2026 12:21:47 +0000
Message-ID: <562444.c5645851236@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5645851236
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> an [explicitly-documented feature](https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests-requirements) that impacts people working with and on NixOS

That's true and fair but it also states that it needs some kind of remote builder: 

> If you run the tests on a macOS machine, you also need a “remote” builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [nix.linux-builder.enable](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.

And it's worth noting that make-disk-image (which is used in a large share of our tests) has been using virtiofs since December 2024 and thus has only been able to be used with nested virt on darwin.

However, I think it's fine to go with this for now as a sort of stopgap solution. I do, however, also think that we have a too tight coupling here where the qemu-vm module tries to do too much and is thus very hard to evolve. Ideally we end up in a state where we have different backends that can be managed in a different lifecycle (e.g. one for Darwin & one for Linux).

It's good to know that @booxter is comitted to help maintain this. 

Let me run the systemd tests really quick and then we can get this merged.
