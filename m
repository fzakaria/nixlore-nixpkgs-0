From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sun, 30 Aug 2026 22:03:25 +0000
Message-ID: <552774.c5471530915@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5471530915
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @arianvp that we should drop 9p support and that this is ultimately the right tradeoff. A few more arguments:

- Creating a disk image with make-disk-image.nix already requires virtiofs (and thus already requires a VM builder on darwin). This is done very regularly in tests in Nixpkgs.
- Container tests need Nix config that is not enabled by default. So we already accept that not everyone can run all tests.
- I don't know the use case of people that run Nix on MacOS but if they primarily write their own tests (and don't just run the one from Nixpkgs) they can still easily do this via `useNixStoreImage` which works on MacOS. Of course then they don't have shared and xch, but those seem pretty niche to me anyways.

> add another Machine backend for a virtualization.framework based driver that might be more compatible and faster on macOS than qemu afterall

I agree with this and I think this is also where the ecosystem is going. This will probably also pave the way to make the VMM more exchangeable in our test driver. Using cloud-hypervisor on Linux, for example, would be interesting as well.

It's not feasible for me to run benchmarks for all tests so I just ran some more random ones and added them to the PR description. I didn't yet find a single test that performed worse with virtiofs.
