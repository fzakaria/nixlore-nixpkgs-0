From: "tgross35" <tgross35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: swapon cannot find mkswap
Date: Wed, 15 Jul 2026 16:21:35 +0000
Message-ID: <450749.c4982864315@nixpkgs.nixlore.dev>
In-Reply-To: <450749@nixpkgs.nixlore.dev>
References: <450749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450749#issuecomment-4982864315
X-GitHub-Login: tgross35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am hitting this error when attempting to set up a swap partition, on a pi same as @Tschebbischeff. This was created separately, no disko. Config:

```nix
  swapDevices = [{
     label = "swap";
  }];
```

And I have gotten different messages depending on whether the partition was set up by the device itself or externally. Set up on another machine:

```text
Jul 15 16:13:14 dev1 systemd[1]: Activating swap /dev/disk/by-label/swap...
Jul 15 16:13:15 dev1 swapon[14494]: swapon: /dev/mmcblk0p3: swap format pagesize does not match.
Jul 15 16:13:15 dev1 swapon[14494]: swapon: /dev/mmcblk0p3: reinitializing the swap.
Jul 15 16:13:15 dev1 swapon[14505]: swapon: failed to execute mkswap: No such file or directory
Jul 15 16:13:15 dev1 systemd[1]: dev-disk-by\x2dlabel-swap.swap: Swap process exited, code=exited, status=255/EXCEPTION
Jul 15 16:13:15 dev1 systemd[1]: dev-disk-by\x2dlabel-swap.swap: Failed with result 'exit-code'.
Jul 15 16:13:15 dev1 systemd[1]: Failed to activate swap /dev/disk/by-label/swap.
```

Set up locally with `mkswap /dev/...`:

```text
Jul 15 16:17:15 dev1 systemd[1]: Starting Initialisation of swap device /dev/disk/by-label/swap...
Jul 15 16:17:15 dev1 mkswap-dev-disk-byx2dlabel-swap-start[16011]: Creating swap file using dd and mkswap.
Jul 15 16:17:15 dev1 mkswap-dev-disk-byx2dlabel-swap-start[16035]: dd: error writing '/dev/disk/by-label/swap': No space left on device
Jul 15 16:17:15 dev1 mkswap-dev-disk-byx2dlabel-swap-start[16035]: 202+0 records in
Jul 15 16:17:15 dev1 mkswap-dev-disk-byx2dlabel-swap-start[16035]: 201+0 records out
Jul 15 16:17:15 dev1 mkswap-dev-disk-byx2dlabel-swap-start[16035]: 211156992 bytes (211 MB, 201 MiB) copied, 0.0925977 s, 2.3 GB/s
Jul 15 16:17:15 dev1 systemd[1]: mkswap-dev-disk-byx2dlabel-swap.service: Main process exited, code=exited, status=1/FAILURE
Jul 15 16:17:15 dev1 systemd[1]: mkswap-dev-disk-byx2dlabel-swap.service: Failed with result 'exit-code'.
Jul 15 16:17:15 dev1 systemd[1]: Failed to start Initialisation of swap device /dev/disk/by-label/swap.
```

I have no idea why it's even looking for `mkswap`, the partition already exists so it should just need to `swapon`.

> I suspect that [#447030](https://github.com/NixOS/nixpkgs/pull/447030) might be the culprit since I'm using btrfs.

I am not using btrfs and I expect that patch would cause a failure to find `btrfs` rather than `mkswap` if something was missing, but @qbisi might be able to confirm.
