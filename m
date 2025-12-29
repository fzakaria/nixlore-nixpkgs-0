From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: warn when command exits but stdout stays open
Date: Mon, 29 Dec 2025 12:15:44 +0000
Message-ID: <471141.c3696368387@nixpkgs.nixlore.dev>
In-Reply-To: <471141@nixpkgs.nixlore.dev>
References: <471141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471141#issuecomment-3696368387
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely good, but less portable, so I don't know if we'll end up replacing it entirely, but the serial backdoor can be brought back if needed for non-NixOS, which is not really a thing yet anyway.

What are you worried about specifically? Some thoughts from my end:

* Inside the guest we just leverage systemd for that, so any modern Linux distro (I'm aware that there are ideas to run tests with other distros with this) should be usable. In fact, `test.thing - a test-runner that already supports multi-distro use-cases - has even written a polyfill for that: https://codeberg.org/lis/test.thing/src/branch/main/workarounds
* for the host-OS I haven't checked if macos works fine with [vhost-device-vsock](https://github.com/rust-vmm/vhost-device/blob/main/vhost-device-vsock/README.md), but I think a goal of this project is to be no longer Linux-specific. Anyways, I'm adding support for that in https://github.com/NixOS/nixpkgs/pull/453305 because we'd need it anyways for the default backdoor (otherwise we'd need `extra-sandbox-paths = /dev/vhost-vsock` and vsock numbers are host-global)
* If it's about the hypervisor then I can say that e.g. cloud-hypervisor is supporting vsock with sockets on the host-side natively IIRC. Admittedly I haven't checked on how to implement this with nspawn which is an open, yet required thing to check, yes.
