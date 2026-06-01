From: "cvandesande" <cvandesande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Mon, 01 Jun 2026 20:09:50 +0000
Message-ID: <524389.c4596094469@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4596094469
X-GitHub-Login: cvandesande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it. Since I added the workaround I haven't repro'd the issue. So I don't have a `udevadm info` sample.

The reason I think `SYSTEMD_READY` is relevant is systemd’s own udev rule. On my current systemd 260.1, `99-systemd.rules` contains:

  ```udev
  # Ignore encrypted devices with no identified superblock on it, since
  # we are probably still calling mke2fs or mkswap on it.
  SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{ID_PART_TABLE_TYPE}=="", ENV{ID_FS_USAGE}=="", ENV{SYSTEMD_READY}="0"
```
  And systemd.device(5) says SYSTEMD_READY=0 makes systemd consider the device unplugged even if it exists in the udev tree.

  So the suspected sequence is:

  1. swap setup creates an encrypted block
 2. systemd sees it, but there's no filesystem so it's marked not ready `SYSTEMD_READY=0`
3. Then `mkswap` is run and the swap signatures is written, which should be usable, but the race is that systemd for some reason doesn't notice it, so keeps it marked not ready
4. If I run 
```
udevadm trigger --action=change /dev/mapper/...
udevadm settle
```
The udev does see the swap signature and systemd marks it ready

  That's also what I saw in the journald logs
```
  May 26 12:03:53 nuc systemd[1]: Expecting device /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap...
  May 26 12:05:24 nuc systemd[1]: Timed out waiting for device /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap.
  May 26 12:08:04 nuc sudo[3090]: ... COMMAND=/run/current-system/sw/bin/udevadm trigger --action=change /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap
  May 26 12:08:34 nuc systemd[1]: Activating swap /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap...
  May 26 12:08:34 nuc systemd[1]: Activated swap /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap.
```
