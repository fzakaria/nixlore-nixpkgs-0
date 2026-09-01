From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: BTRFS, failures writing large files, "read only filesytem" or "no space left on device
Date: Tue, 01 Sep 2026 19:26:33 +0000
Message-ID: <558898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558898
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since a few weeks I am experiencing very strange bugs on BTRFS. I have a 4TB NVME

BTRFS is locking up the filesystem as read only or proclaiming "no storage left on device" even though there should be enough. This happens even when a very large percentage is empty and seems to be specific to large amounts of files over 50GB.

### Steps to reproduce

1. I had 100GB of storage space free, but when I added files that should have left 70GB free, I got "no space left on device" errors and the filesystem went read only
2. I reproduced this another time, this time with 150GB of storage space left!
3. I used dd to clone to another identical 4TB NVME (Lexar SSD NQ790 4TB) and had the exact same issue
4. I then removed a ton of files and currently the system is usable again.
5. I wanted to get about 200GB worth of files, split into 10 parts to my system. The program used was qbittorrent. I formatted a 460GB SATA SSD (Crucial CT500MX500SSD1 connected with a ASMedia ASM1051E USB 3.0 adapter) with luks2 and BTRFS (all defaults) and moved a few other files, in total about 100GB over there, then attempted to download the 200GB. This went fine until about 80% when I got "no space left on device" errors. there should have been 150GB free space left! The sata SSD is not new but smartctl says it still has 88% lifetime)
6. I reformatted one of the identical 4TB NVME SSDs with luks (defaults) and BTRFS (defaults, using xxhash algo) and attempted to copy all the files over there. Absolutely no storage issues should occur here but they did! I got "read only filesystem" again

### Expected behaviour

not fail

### Screenshots

_No response_

### Relevant log output

```console
kernel journalctl only from the last occurrence (copying of 200GB of files to empty freshly formatted BTRFS using xxhash on LUKS2, using cachyos kernel currently

Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#18 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD OUT
Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#18 CDB: Write(16) 8a 00 00 00 00 00 12 ec 08 e0 00 00 01 60 00 00
Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#17 uas_eh_abort_handler 0 uas-tag 6 inflight: CMD OUT
Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#17 CDB: Write(16) 8a 00 00 00 00 00 12 ec 04 e0 00 00 04 00 00 00
Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#16 uas_eh_abort_handler 0 uas-tag 5 inflight: CMD
Sep 01 20:51:44 PC kernel: sd 2:0:0:0: [sdc] tag#16 CDB: Write(16) 8a 00 00 00 00 00 12 cc 08 e0 00 00 01 60 00 00
Sep 01 20:52:14 PC kernel: sd 2:0:0:0: [sdc] tag#12 uas_eh_abort_handler 0 uas-tag 2 inflight: CMD
Sep 01 20:52:14 PC kernel: sd 2:0:0:0: [sdc] tag#12 CDB: Synchronize Cache(10) 35 00 00 00 00 00 00 00 00 00
Sep 01 20:52:14 PC kernel: scsi host2: uas_eh_device_reset_handler start
Sep 01 20:52:14 PC kernel: usb 4-2: reset SuperSpeed Plus Gen 2x1 USB device number 6 using xhci_hcd
Sep 01 20:52:14 PC kernel: usb 4-2: disable of device-initiated U1 failed.
Sep 01 20:52:15 PC kernel: usb 4-2: enable of device-initiated U1 failed.
Sep 01 20:52:15 PC kernel: scsi host2: uas_eh_device_reset_handler success
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#18 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#18 CDB: Test Unit Ready 00 00 00 00 00 00
Sep 01 20:52:25 PC kernel: scsi host2: uas_eh_device_reset_handler start
Sep 01 20:52:25 PC kernel: usb 4-2: reset SuperSpeed Plus Gen 2x1 USB device number 6 using xhci_hcd
Sep 01 20:52:25 PC kernel: usb 4-2: disable of device-initiated U1 failed.
Sep 01 20:52:25 PC kernel: usb 4-2: enable of device-initiated U1 failed.
Sep 01 20:52:25 PC kernel: scsi host2: uas_eh_device_reset_handler success
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: Device offlined - not ready after error recovery
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: Device offlined - not ready after error recovery
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: Device offlined - not ready after error recovery
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: Device offlined - not ready after error recovery
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#12 FAILED Result: hostbyte=DID_TIME_OUT driverbyte=DRIVER_OK cmd_age=71s
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#12 CDB: Synchronize Cache(10) 35 00 00 00 00 00 00 00 00 00
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 314607744 op 0x1:(WRITE) flags 0x3800 phys_seg 1 prio class 2
Sep 01 20:52:25 PC kernel: BTRFS warning (device dm-3): lost super block write due to IO error on /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 (-5)
Sep 01 20:52:25 PC kernel: btrfs_dev_stat_inc_and_print: 3120 callbacks suppressed
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 1, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#16 FAILED Result: hostbyte=DID_TIME_OUT driverbyte=DRIVER_OK cmd_age=71s
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#16 CDB: Write(16) 8a 00 00 00 00 00 12 cc 08 e0 00 00 01 60 00 00
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 315361504 op 0x1:(WRITE) flags 0x101000 phys_seg 44 prio class 2
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 2, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 3, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 4, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 5, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 7, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 8, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 9, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#17 FAILED Result: hostbyte=DID_ERROR driverbyte=DRIVER_OK cmd_age=71s
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 10, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#17 CDB: Write(16) 8a 00 00 00 00 00 12 ec 04 e0 00 00 04 00 00 00
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 317457632 op 0x1:(WRITE) flags 0x105000 phys_seg 128 prio class 2
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 6, rd 0, flush 0, corrupt 0, gen 0
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#18 FAILED Result: hostbyte=DID_ERROR driverbyte=DRIVER_OK cmd_age=71s
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: [sdc] tag#18 CDB: Write(16) 8a 00 00 00 00 00 12 ec 08 e0 00 00 01 60 00 00
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 317458656 op 0x1:(WRITE) flags 0x101000 phys_seg 44 prio class 2
Sep 01 20:52:25 PC kernel: sd 2:0:0:0: rejecting I/O to offline device
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 344060400 op 0x1:(WRITE) flags 0x100000 phys_seg 32 prio class 2
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 344061680 op 0x1:(WRITE) flags 0x100000 phys_seg 96 prio class 2
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 344065776 op 0x1:(WRITE) flags 0x100000 phys_seg 64 prio class 2
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 344104600 op 0x1:(WRITE) flags 0x100000 phys_seg 32 prio class 2
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 516736072 op 0x1:(WRITE) flags 0x100000 phys_seg 128 prio class 2
Sep 01 20:52:25 PC kernel: I/O error, dev sdc, sector 516737352 op 0x1:(WRITE) flags 0x104000 phys_seg 128 prio class 2
Sep 01 20:52:25 PC kernel: BTRFS warning (device dm-3): lost super block write due to IO error on /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 (-5)
Sep 01 20:52:25 PC kernel: BTRFS error (device dm-3): error writing primary super block to device 1
Sep 01 20:52:25 PC kernel: BTRFS: error (device dm-3) in write_all_supers:4100: errno=-5 IO failure (1 errors while writing supers)
Sep 01 20:52:25 PC kernel: BTRFS info (device dm-3 state E): forced readonly
Sep 01 20:52:26 PC kernel: BTRFS warning (device dm-3 state E): Skipping commit of aborted transaction.
Sep 01 20:52:26 PC kernel: BTRFS error (device dm-3 state EA): Transaction aborted (error -5)
Sep 01 20:52:26 PC kernel: BTRFS: error (device dm-3 state EA) in cleanup_transaction:2038: errno=-5 IO failure
Sep 01 20:52:36 PC kernel: blk_print_req_error: 274 callbacks suppressed
Sep 01 20:52:36 PC kernel: I/O error, dev sdc, sector 326629776 op 0x1:(WRITE) flags 0x100000 phys_seg 85 prio class 2
Sep 01 20:52:36 PC kernel: I/O error, dev sdc, sector 326629520 op 0x1:(WRITE) flags 0x100000 phys_seg 32 prio class 2
Sep 01 20:52:36 PC kernel: btrfs_dev_stat_inc_and_print: 184 callbacks suppressed
Sep 01 20:52:36 PC kernel: BTRFS error (device dm-3 state EA): bdev /dev/mapper/luks-68de42ed-5351-471a-bb00-8589d0eee2c8 errs: wr 195, rd 0, flush 0, corrupt 0, gen 0
```

### Additional context

this occurs when using the default crc32c and xxhash algo

it occurs on LUKS2 devices, unencrypted was not tested

it occurs on SATA and NVME devices

it occurs on the longterm 6.18 kernel, on vanilla and the cachyos build I currently use

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260831.34ab990`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fmasn49f010z71q951x7l7cbyld8p4fl-source`


### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @zowoq @balsoft @andir @leona-ya @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558898
