From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: work around bcachefs mount failures
Date: Mon, 27 Oct 2025 19:11:56 +0000
Message-ID: <451444.c3452890835@nixpkgs.nixlore.dev>
In-Reply-To: <451444@nixpkgs.nixlore.dev>
References: <451444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451444#issuecomment-3452890835
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, first of all, we need to be considering systemd initrd as the most important thing, because we are hopefully going to be switching that on by default for 26.05, shortly after 25.11 is branched off.

In systemd initrd, the way to fix this is with smarter udev rules. But currently udev doesn't have the sort of feature set that would be required to do this properly. The upstream udev rules for btrfs *partially* fix this problem for btrfs by marking devices as `SYSTEMD_READY=0` until the last device in the array has appeared. But this has an unacceptable tradeoff where the system won't be able to timeout waiting for the last device and attempt a degraded mount with a subset of disks.

The workaround I mentioned before handles all of this perfectly; by specifying the FS UUID as the device, any device in the array is able to satisfy that hard dependency, and then the `x-systemd.wants=` options create *soft* dependencies on every member device. If any of them times out, the mount unit will proceed as long as *one* of them has appeared, and the mount unit will succeed or fail depending on whether the user has configured the `degraded` option and whether there are sufficient disks for a degraded mount.

No, it's not ideal to have to list each device manually. But so far it's the only way to specify the combination of hard and soft dependencies that are necessary. To fix this properly, we would need btrfs-style udev rules that can timeout and switch back to `SYSTEMD_READY=1` *eventually*, if the other devices don't appear. I have not yet found a way to make that work, and the best thoughts I've had so far require new udev features.

So, that's all about systemd initrd, but this PR is written for scripted initrd. I think that any fix we create for scripted initrd needs to be *at least in the same direction* as the fix for systemd initrd. When we switch the default initrd, we want the fix to either be compatible, or require only minimal and obvious migration. Going from *having a fix in scripted initrd*, to *not having a fix in systemd initrd*, or to *having a completely different fix*, is IMO not great.
