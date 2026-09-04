From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Fri, 04 Sep 2026 09:12:38 +0000
Message-ID: <479283.c5538282623@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-5538282623
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this PR while getting the camera working on an XPS 13 9350 (Lunar Lake, OV02C10). I got there in the end, and two of the things I hit seem relevant to the in-tree vs out-of-tree discussion above.

First, on the coredump: I don't get one, but I'm also not loading the full OOT driver set. The in-tree ipu7 core + ISYS on 6.18 work fine for me. The only piece genuinely missing upstream is PSYS, so I build `ipu7-drivers` but let it produce just `intel-ipu7-psys` against the in-tree core, and leave `ipu_bridge` alone — current ipu7-drivers links against it for ACPI sensor enumeration. Blacklisting `ipu_bridge` and pulling in the OOT `ipu_acpi` instead is the older arrangement, and mixing the two is where things went sideways for me. Might be worth checking whether the crash @pseudocc saw is that mix rather than the in-tree module as such. If it is, this could drop most of the OOT module and keep only PSYS, which I think would settle @K900's objection.

Boot looks like this here on 6.18.49:

```
intel-ipu7 0000:00:05.0: Found supported sensor OVTI02C1:00
intel-ipu7 0000:00:05.0: Connected 1 cameras
intel_ipu7_isys.isys intel_ipu7.isys.40: bind ov02c10 16-0036 nlanes is 2 port is 0
intel_ipu7_isys.isys intel_ipu7.isys.40: All sensor registration completed.
intel_ipu7_psys.psys intel_ipu7.psys.40: IPU psys probe done.
```

Second thing is sensor-specific and I think it's a real gap: on OV02C10 the sensor sits behind a CVS chip (`INTC10DE:00`) that keeps ownership until something does a handshake. Until that happens `ov02c10` can't read the chip-ID register and the probe fails with -121 every boot, so you get no camera regardless of how good the userspace side is. The driver for it is `intel_cvs` from [intel/vision-drivers](https://github.com/intel/vision-drivers), which isn't upstream and isn't in this PR. rev `845d6f8` is the one you want on LNL — it includes the protocol-1.0 probe fix, without which the handshake bails on `SET_HOST_IDENTIFIER` returning -EIO. Context in [intel/vision-drivers#32](https://github.com/intel/vision-drivers/issues/32), and there's a mainline series in flight ([lore](https://lore.kernel.org/linux-media/20260514184431.288353-1-miguel.vadillo@intel.com/)). So as it stands the module here won't give a working camera on OV02C10 machines. No idea how many other IPU7 sensors sit behind CVS; ov08x40 clearly doesn't, since @pseudocc has that working.

One testing gotcha that cost me a couple of hours, in case anyone reviews this by grabbing a frame: the HAL's *first* buffer is always flat (NV12 Y=16, U=V=128), the next few are around Y=0, and AE only converges by frame ~30. So `num-buffers=1` gives you a solid black frame off a perfectly working camera. Capture 150 and look at the last one. Related: I could not reproduce [intel/ipu7-camera-hal#52](https://github.com/intel/ipu7-camera-hal/issues/52) here — HAL `e4a08b1` and `11d8aff0` produced the same picture once exposure settled, each with its own `/etc/camera` since the OV02C10 graph config differs between them.

My config is at [hosts/coltrane/ipu7.nix](https://github.com/xsteadfastx/nix/blob/0fb95aedb3303c4369a62f02b9b26d6ab8f06e10/hosts/coltrane/ipu7.nix) if it's useful to diff against. It's a host module, not shaped for upstream, but the derivations are close to this PR's plus the `intel_cvs` one. One extra bit that might belong in the module here: the IPU7 exposes 32 raw ISYS capture nodes, and GStreamer's device provider happily lists all of them as cameras ahead of the v4l2-relayd loopback, so anything using `GstDeviceMonitor` (cheese, for one) picks a dead node by default. I hide them with a udev rule matching `ENV{ID_V4L_PRODUCT}=="ipu7"`.

Only tested on ipu7x with OV02C10, so take the ipu75xa side of this PR as unverified by me.
