From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Wed, 19 Aug 2026 12:42:06 +0000
Message-ID: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The Systemd `expand-root-partition.service` defined in [`sd-image.nix`](https://github.com/NixOS/nixpkgs/blob/8b98a3309156a9c9fd9689d48f2cc0fcb4a4258e/nixos/modules/installer/sd-card/sd-image.nix#L380-L410) fails on first boot with:

```
sfdisk: failed to parse partition number: '--no-reread'
```

The current service's script is:

https://github.com/NixOS/nixpkgs/blob/8b98a3309156a9c9fd9689d48f2cc0fcb4a4258e/nixos/modules/installer/sd-card/sd-image.nix#L399-L409

From some reason, on my embedded system (details below), `lsblk -npo PARTN $rootPart` comes back empty, so `-N$partNum` collapses to bare `-N`, and `sfdisk` consumes the next token (`--no-reread`) as if it were the (missing) partition number -- hence the error text above.

Notably, `lsblk -npo PKNAME $rootPart` (the line right above it, querying the very same `$rootPart`) resolves correctly every time. Only `PARTN` comes back empty.

### Steps to reproduce

- Board: [DE1-SoC](https://www.terasic.com.tw/cgi-bin/page/archive_download.pl?Language=English&No=836&FID=ae336c1d5103cac046279ed1568a8bc3).
- Root filesystem is a plain MBR partition on an SD card (`/dev/mmcblk0p2`)
- Root filesystem is booted via generic-extlinux-compatible + U-Boot for this board.

`systemctl status expand-root-partition.service` on a freshly flashed SD card:

```
× expand-root-partition.service - Grow the root partition and filesystem to fill the SD card
     Loaded: loaded (/etc/systemd/system/expand-root-partition.service; enabled; preset: ignored)
     Active: failed (Result: exit-code)
 Invocation: 4d13237c50c54879b4b2b697cb9bb54d
    Process: 331 ExecStart=/nix/store/ddidw328c6zi369rsdsb5klq58vy6hvj-unit-script-expand-root-partition-start/bin/expand-root-partition-start (code=exited, status=1/FAILURE)
   Main PID: 331 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 1.7M read, 0B written
   Mem peak: 2.6M
        CPU: 207ms

Mar 17 19:56:25 fpga systemd[1]: Starting Grow the root partition and filesystem to fill the SD card...
Mar 17 19:56:26 fpga expand-root-partition-start[359]: sfdisk: failed to parse partition number: '--no-reread'
Mar 17 19:56:26 fpga systemd[1]: expand-root-partition.service: Main process exited, code=exited, status=1/FAILURE
Mar 17 19:56:26 fpga systemd[1]: expand-root-partition.service: Failed with result 'exit-code'.
Mar 17 19:56:26 fpga systemd[1]: Failed to start Grow the root partition and filesystem to fill the SD card.
Mar 17 19:56:26 fpga systemd[1]: expand-root-partition.service: Consumed 207ms CPU time over 1.000s wall clock time, 2.6M memory peak, 1.7M read from disk.
```

Running the same `findmnt`/`lsblk` commands manually, after boot, works fine:

```
# findmnt -n -o SOURCE /
/dev/mmcblk0p2
# lsblk -npo PKNAME,PARTN /dev/mmcblk0p2
/dev/mmcblk0 2
```

### Ruling out a udev-readiness race

Since `expand-root-partition.service` is deliberately ordered before `sysinit.target` (`after = [ "local-fs.target" ]` only), our first theory was that it races ahead of `systemd-udevd.service` finishing its post-`switch_root` coldplug. A `journalctl -b -u expand-root-partition -u systemd-udevd -u local-fs.target -o short-precise` confirmed `local-fs.target` is reached *twice* in one boot (once in the initrd, once after `switch_root`), and the second time, `expand-root-partition.service` starts a mere 79ms after `local-fs.target`, before the real system's fresh `systemd-udevd.service` has even logged its own startup line:

```
Mar 17 19:56:25.416739 fpga systemd[1]: Starting Rule-based Manager for Device Events and Files...
Mar 17 19:56:25.677071 fpga systemd[1]: Reached target Local File Systems.
Mar 17 19:56:25.756937 fpga systemd[1]: Starting Grow the root partition and filesystem to fill the SD card...
Mar 17 19:56:25.996270 fpga systemd-udevd[328]: Using default interface naming scheme 'v261'.
Mar 17 19:56:26.716000 fpga expand-root-partition-start[359]: sfdisk: failed to parse partition number: '--no-reread'
...
Mar 17 19:56:27.291753 fpga systemd[1]: Started Rule-based Manager for Device Events and Files.
```

I then explicitly added `after = [ "systemd-udevd.service" ]` plus an `udevadm settle` at the top of the script, to rule the race in or out. The service now starts *after* udevd fully reports "Started", and after `udevadm settle` itself completes (~820ms gap between "Starting Grow..." and the failure) -- and it **still fails identically**:

```
Mar 17 19:56:26.935324 fpga systemd[1]: Reached target Local File Systems.
Mar 17 19:56:27.173956 fpga systemd-udevd[329]: Using default interface naming scheme 'v261'.
Mar 17 19:56:28.200402 fpga systemd[1]: Started Rule-based Manager for Device Events and Files.
Mar 17 19:56:28.288015 fpga systemd[1]: Starting Grow the root partition and filesystem to fill the SD card...
Mar 17 19:56:29.108004 fpga expand-root-partition-start[404]: sfdisk: failed to parse partition number: '--no-reread'
```

So this isn't a udev-readiness race. `PARTN`'s own description ("partition number as read from the partition table") suggests it's resolved via `blkid` parsing the raw disk, unlike `PKNAME`, which is presumably a plain sysfs/parent-device lookup and works reliably every time -- but we didn't dig further into *why* the `blkid`-backed lookup specifically fails this early in boot on this board.

### Expected behaviour

Deriving the partition number directly from `$rootPart`/`$bootDevice` as plain strings, instead of `lsblk -npo PARTN`, avoids the problem entirely:

```nix
  systemd.services.expand-root-partition.script = lib.mkForce ''
    rootPart=$(${lib.getExe' pkgs.util-linux "findmnt"} -n -o SOURCE /)
    bootDevice=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo PKNAME "$rootPart")
    partNum=''${rootPart#"$bootDevice"}
    partNum=''${partNum#p}

    echo ",+," | ${lib.getExe' pkgs.util-linux "sfdisk"} -N"$partNum" --no-reread "$bootDevice"
    ${lib.getExe' pkgs.parted "partprobe"}
    ${lib.getExe' pkgs.e2fsprogs "resize2fs"} "$rootPart"
  '';
```

### Additional context

The full Nix flake with which I build this system is available here:

- https://gitlab.com/doronbehar/lab-QD-FPGA-orchestrator

Also, Claude-Code was used to write a few paragraphs here, and debug the issue including the workaround.

### System metadata

Irrelevant, flake is available above.

### Notify maintainers

It was a bit hard to track down people who were involved in that script, but here's those I'm sure enough have been involved:

- @r-vdp according to 6ab12a513a4debf1443a583fb5b2a3a072d561a7
- @mayl & @SuperSandro2000 per https://github.com/NixOS/nixpkgs/pull/390183

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554294
