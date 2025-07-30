From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:38:30 +0000
Message-ID: <429189.r3069755619@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#pullrequestreview-3069755619
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! I have wanted VM tests for nix‐darwin for a long while now. There is some prior art by @Enzime (https://github.com/nix-darwin/nix-darwin/pull/1000) and @winterqt (I believe unpublished), but those didn’t use the full NixOS VM test framework. I would love to be able to use the existing mechanisms to test nix‐darwin, and remember looking into the possibility of using QEMU to make that possible; it’s very cool to see it proven out this far and I’m curious what led you to doing this work.

However, I have significant concerns about this approach. The code here only works with `x86_64-darwin`; the latest macOS won’t even run on that platform in a year’s time, and although we’re still working out [the exact deprecation timeline](https://github.com/NixOS/nixpkgs/pull/415566), the platform clearly has a limited remaining lifespan, and it’s only still built on Hydra with slow user‐space emulation on `aarch64-darwin` hardware.

There has been work to make QEMU able to host Apple Silicon macOS guests, and I see that [at least some of it has been merged upstream](https://www.qemu.org/docs/master/system/arm/vmapple.html). However, there are severe limitations: it cannot handle installing a new VM and it doesn’t support macOS ≥ 13 guests. macOS 12 is already end‐of‐life, and the plan is for Nixpkgs 25.11 to support only macOS ≥ 14, as macOS 13 will be end‐of‐life by the time of its release. So using QEMU for `aarch64-darwin` guests seems like a non‐starter at present.

I don’t think we would want to pursue `x86_64-darwin`‐only functionality at this juncture, and I wouldn’t expect that QEMU’s `aarch64-darwin` guest support will become production‐ready any time soon. Therefore, it doesn’t seem like a QEMU‐based solution is the way to go, at least for now.

The reason QEMU’s support for this is so patchy is that it builds on top of the raw Hypervisor framework rather than the higher‐level Virtualization framework, which has first‐class support for macOS guests. There are tools like [Tart](https://tart.run) that use the Virtualization framework to manage automation of macOS guests on Apple Silicon, including things like automated macOS installation; that’s what was used in @Enzime’s earlier work.

Unfortunately, Tart is non‐free, although of course given that macOS is as well, that may not be a hard blocker; I think there are alternatives, but I haven’t done a deep dive on the options. It only supports Apple Silicon, but that doesn’t seem like as big of a problem these days. In any case, the test framework would require further adaptation to use with any non‐QEMU VMM, of course, but I don’t see any other practical option for macOS VM tests at this point.

FWIW, the macOS EULA only allows using macOS on two guest VMs simultaneously on a given host (and this is technologically enforced by the Virtualization framework). So we will be limited to two nodes for macOS tests, which would be rather unfortunate perf‐wise in terms of running a full nix‐darwin test suite, but oh well.

I’ve left some additional comments on the implementation inline, but they’re probably not too relevant given the above issues with the QEMU‐based approach.
