From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Tue, 17 Nov 2026 17:20:59 +0000
Message-ID: <589203.c6955506480@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#issuecomment-6955506480
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RaitoBezarius, really nice to see this, testing installers on non-NixOS distros has been missing for a long time!

We've been working (@kmein did most of it) on something closely related that might be useful to you: https://github.com/applicative-systems/nix-and-match

Instead of a new tester, it plugs into `runNixOSTest`: non-NixOS VMs (cloud images, booted via cloud-init) become nodes on the same test network as NixOS VMs, with addresses and hosts entries like any other node, and the usual sync driver API (`succeed`, `wait_for_unit`, `subtest`, interactive driver, …).
That makes it easy to have, e.g., a NixOS node act as a mirror, binary cache or remote builder for the foreign machines.
It currently runs on 16 distros (Debian, Ubuntu, Fedora, Arch, Alma, Rocky, Oracle, openSUSE, Amazon) plus Talos.

As an example, I added Lix installer tests: https://github.com/applicative-systems/nix-and-match/tree/main/examples/lix-on-distros
They run the `curl … | sh -s -- install` one-liner unchanged against a NixOS node that impersonates `install.lix.systems` and `releases.lix.systems`, then build, build remotely, substitute from a cache, reboot and uninstall. A second check runs the installer's own cure-self cases. (don't look too closely, i obviously vibe coded it for demonstration purposes. i am sure real lix developers would test it much better and more thorough)
On all 16 distros, everything works (except two things, which look like installer bugs but i am not sure).

Your approach has things ours doesn't: no cloud-init and nothing installed in the guest, SSH over vsock instead of a serial shell, and a path to Darwin.
I think the two fit together well, e.g. vsock/SSH as a second way to reach foreign machines inside the existing driver, which already has vsock support for `sshBackdoor`. Then image tests could mix both kinds of machines with NixOS nodes.
I'd be glad to help work on that, whatever direction you prefer. Let me know what you think!
