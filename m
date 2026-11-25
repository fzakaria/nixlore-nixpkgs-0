From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Wed, 25 Nov 2026 16:59:33 +0000
Message-ID: <589203.c7168838153@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#issuecomment-7168838153
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @RaitoBezarius, really nice to see this, testing installers on non-NixOS distros has been missing for a long time!
> 
> We've been working (@kmein did most of it) on something closely related that might be useful to you: [applicative-systems/nix-and-match](https://github.com/applicative-systems/nix-and-match?rgh-link-date=2026-11-17T17%3A20%3A59Z)
> 
> Instead of a new tester, it plugs into `runNixOSTest`: non-NixOS VMs (cloud images, booted via cloud-init) become nodes on the same test network as NixOS VMs, with addresses and hosts entries like any other node, and the usual sync driver API (`succeed`, `wait_for_unit`, `subtest`, interactive driver, …). That makes it easy to have, e.g., a NixOS node act as a mirror, binary cache or remote builder for the foreign machines. It currently runs on 16 distros (Debian, Ubuntu, Fedora, Arch, Alma, Rocky, Oracle, openSUSE, Amazon) plus Talos.
> 
> As an example, I added Lix installer tests: [applicative-systems/nix-and-match@`main`/examples/lix-on-distros](https://github.com/applicative-systems/nix-and-match/tree/main/examples/lix-on-distros?rgh-link-date=2026-11-17T17%3A20%3A59Z) They run the `curl … | sh -s -- install` one-liner unchanged against a NixOS node that impersonates `install.lix.systems` and `releases.lix.systems`, then build, build remotely, substitute from a cache, reboot and uninstall. A second check runs the installer's own cure-self cases. (don't look too closely, i obviously vibe coded it for demonstration purposes. i am sure real lix developers would test it much better and more thorough) On all 16 distros, everything works (except two things, which look like installer bugs but i am not sure).
> 
> Your approach has things ours doesn't: no cloud-init and nothing installed in the guest, SSH over vsock instead of a serial shell, and a path to Darwin. I think the two fit together well, e.g. vsock/SSH as a second way to reach foreign machines inside the existing driver, which already has vsock support for `sshBackdoor`. Then image tests could mix both kinds of machines with NixOS nodes. I'd be glad to help work on that, whatever direction you prefer. Let me know what you think!

Hi tfc, great work here but I don't think it's a good idea to tie this together to the existing test driver. It suffers from a lot of technical debt and accumulation of a rich feature set. I'm more interested into taking a step aside and build an alternative driver that can learn the lessons from the original test driver and supersede it at some point.

The original test driver has some severe shortcomings that are causing a lot of issues for my usage under heavy load usage and fixing them without breaking the backward compatibility is hard.

If you think that having non-NixOS support in the original test driver is a good idea, feel free, but for the reasons I mentioned, I think it's a dead end. It would be better architecturally wise to start from a blank canvas and take a look at what people wants to do with the test driver and design it from there.

I'm already in collaboration with @Ma27 on a couple of these ideas and promised Allison I would make something out of this for the NixOS space already 2 years ago: we can set up a more specific room on the AFNix Zulip on this topic if you are interested.

> > So yeah long story short I think it doesn't hurt to have its own codebase for this for the time being as something experimental or using the extensionn points of the test driver as @tfc does.
> 
> If it'd be helpful, I'd be happy to help set up a NixOS/ repo for that with my GitHub org owner hat on.

Thank you for the support but I'd like to keep it in the monorepo as it's easier. If we want to publish it separately, we could set up monorepo exports systems but otherwise I think I'm completely fine developing it in-tree.

If we wanted to have another tree, I would prefer something that is not GitHub because GitHub is painful these days but I do not see the need for it atm.
