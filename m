From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: only link initrd when enabled
Date: Tue, 19 May 2026 04:14:57 +0000
Message-ID: <517546.c4484321432@nixpkgs.nixlore.dev>
In-Reply-To: <517546@nixpkgs.nixlore.dev>
References: <517546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517546#issuecomment-4484321432
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I have generally perceived `boot.initrd.enable` as controlling whether a configuration utilizes initrd *at all*, not whether it specifically utilizes the in-tree stage 1.

> As would most, if not all, NixOS systems without a stage-1.

Looks like this is a general problem at least for the grub module: https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/nixos/modules/system/boot/loader/grub/install-grub.pl#L464

It just can't actually function for toplevels that don't have initrd.

As for external stage 1 implementations, I can't say I would have called this *supported*, so I don't think it's unreasonable for the interface to change. But it would probably be good to try and define the interface to some degree so that external implementations can reliably exist. The problem we'll have to be conscious of in doing so will be the variation in boot protocol, e.g. the difference between when activation occurs in systemd vs scripted stage 1 (systemd stage 1 runs it in a chroot during stage 1, scripted stage 1 runs it as PID 1 for stage 2).

@samueldr Do you have any ideas about how to define such an interface so that different implementations (or lack thereof) can be specified, and their respective boot protocols can implemented by the boot loader and stage 2 implementations?
