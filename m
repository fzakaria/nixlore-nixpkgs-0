From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: Enable of_pmem/nd_pmem for U-Boot netinst
Date: Tue, 04 Aug 2026 11:50:55 +0000
Message-ID: <527458.c5178591895@nixpkgs.nixlore.dev>
In-Reply-To: <527458@nixpkgs.nixlore.dev>
References: <527458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527458#issuecomment-5178591895
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how you can also do this from a local storage device, from a dtb (because of course your U-Boot doesn't necessarily provide the right one...) and the iso image. Here I'm doing it from a virtio-blk device in QEMU but anything that your U-Boot supports would work.

Notably this bypasses needing to have the device-specific storage driver available in the initramfs. Not a problem in QEMU of course but this is just a demo.


```
=> ls virtio 0
 1805563904   nixos-minimal-26.11pre708350.gfedcba-aarch64-linux.iso
  1048576   qemu.dtb

2 file(s), 0 dir(s)

=> load virtio 0 0x80000000 nixos-minimal-26.11pre708350.gfedcba-aarch64-linux.iso
                 ^^^^^^^^^^ This needs to be 2 MiB aligned IIRC (I usually just align it to 1 GiB)
1805563904 bytes read in 408 ms (4.1 GiB/s)
=> load virtio 0 0x70000000 qemu.dtb
1048576 bytes read in 1 ms (1000 MiB/s)
=> blkmap create iso
Created "iso"
=> blkmap map iso 0 0x400000 mem 0x80000000 preserve
                  ^^^^^^^^^^ Block range, in units of 512-byte blocks. Usually starts at 0 and goes to enough to fit the image.
Block 0x0+0x400000 mapped to 0x80000000
=> bootefi bootmgr 0x70000000
                   ^^^^^^^^^^ The third arg is the FDT address
```

cc @ElvishJerricco as discussed on matrix
