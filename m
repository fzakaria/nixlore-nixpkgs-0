From: "fabianbuettner" <fabianbuettner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: aarch64 build (GCC 15) segfaults in bundled SQLite (unixShmLock / WAL)
Date: Sun, 31 May 2026 10:33:26 +0000
Message-ID: <526286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526286
X-GitHub-Login: fabianbuettner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The aarch64 pihole-ftl 6.6.2 binary from cache.nixos.org crashes right on startup with a SIGSEGV inside SQLite's WAL shared-memory locking, when FTL opens its database.

gdb backtrace:
```
#0  0x0000000000000000 in ?? () 
#1  unixShmLock ()
#2  walIndexReadHdr ()
#3  walTryBeginRead ()
#4  sqlite3PagerSharedLock ()
#5  btreeBeginTrans ()
#6  sqlite3InitOne () / sqlite3ReadSchema ()
...
#14 db_init ()
#15 FTL_fork_and_bind_sockets ()
#16 main_dnsmasq () / main ()
```
### Steps to reproduce

Starting pihole-ftl on my Raspberry Pi 3B segfaults almost immediately and then enters a restart loop.

### Expected behaviour

pihole-ftl should be able to start up and serve DNS.

### Screenshots

_No response_

### Relevant log output
```sudo tail -n 80 /var/log/pihole/FTL.log
2026-05-31 10:34:21.156 CEST [6294M] INFO: ########## FTL started on anubis! ##########
2026-05-31 10:34:21.156 CEST [6294M] INFO: FTL branch: master
2026-05-31 10:34:21.156 CEST [6294M] INFO: FTL version: v6.6.2
2026-05-31 10:34:21.156 CEST [6294M] INFO: FTL commit: builtfromreleasetarball
2026-05-31 10:34:21.156 CEST [6294M] INFO: FTL date: 1970-01-01
2026-05-31 10:34:21.156 CEST [6294M] INFO: FTL user: pihole
2026-05-31 10:34:21.156 CEST [6294M] INFO: Compiled for aarch64 (compiled locally) using gcc (GCC) 15.2.0
2026-05-31 10:34:22.611 CEST [6294M] INFO: 1 FTLCONF environment variable found (1 used, 0 invalid, 0 ignored)
2026-05-31 10:34:22.612 CEST [6294M] INFO:    [✓] FTLCONF_webserver_api_password is used
2026-05-31 10:34:22.614 CEST [6294M] INFO: Parsed config file /etc/pihole/pihole.toml successfully
2026-05-31 10:34:22.614 CEST [6294M] WARNING: Unable to read PID from file: No such file or directory
2026-05-31 10:34:22.614 CEST [6294M] INFO: PID file does not exist or not readable
2026-05-31 10:34:22.614 CEST [6294M] INFO: No other running FTL process found.
2026-05-31 10:34:22.622 CEST [6294M] WARNING: Unable to write PID to file: Permission denied
2026-05-31 10:34:22.622 CEST [6294M] INFO: PID of FTL process: 6294
2026-05-31 10:34:22.624 CEST [6294M] INFO: listening on 0.0.0.0 port 53
2026-05-31 10:34:22.624 CEST [6294M] INFO: listening on :: port 53
2026-05-31 10:34:22.628 CEST [6294M] WARNING: Unable to write PID to file: Permission denied
2026-05-31 10:34:22.628 CEST [6294M] INFO: PID of FTL process: 6294
2026-05-31 10:34:22.631 CEST [6294M] INFO: !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
2026-05-31 10:34:22.631 CEST [6294M] INFO: ---------------------------->  FTL crashed!  <----------------------------
2026-05-31 10:34:22.631 CEST [6294M] INFO: !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
2026-05-31 10:34:22.632 CEST [6294M] INFO: Please report a bug at https://github.com/pi-hole/FTL/issues
2026-05-31 10:34:22.632 CEST [6294M] INFO: and include in your report already the following details:
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL has been running for 1 seconds
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL branch: master
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL version: v6.6.2
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL commit: builtfromreleasetarball
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL date: 1970-01-01
2026-05-31 10:34:22.632 CEST [6294M] INFO: FTL user: started as pihole, ended as pihole
2026-05-31 10:34:22.632 CEST [6294M] INFO: Compiled for aarch64 (compiled locally) using gcc (GCC) 15.2.0
2026-05-31 10:34:22.632 CEST [6294M] INFO: Process details: MID: 0
2026-05-31 10:34:22.632 CEST [6294M] INFO:                  PID: 6294
2026-05-31 10:34:22.633 CEST [6294M] INFO:                  TID: 6294
2026-05-31 10:34:22.633 CEST [6294M] INFO:                  Name: pihole-FTL
2026-05-31 10:34:22.633 CEST [6294M] INFO: Received signal: Segmentation fault
2026-05-31 10:34:22.633 CEST [6294M] INFO:      at address: (nil)
2026-05-31 10:34:22.633 CEST [6294M] INFO:      with code:  SEGV_MAPERR (Address not mapped to object)
2026-05-31 10:34:22.633 CEST [6294M] INFO: Backtrace (3 frames):
2026-05-31 10:34:22.649 CEST [6294M] INFO:   #0   0x5abcd5b75b  (pihole-FTL  generate_backtrace+0x4b)
2026-05-31 10:34:22.669 CEST [6294M] INFO:   #1   0x5abcd5bee3  (pihole-FTL, no debug info)
2026-05-31 10:34:22.689 CEST [6294M] INFO:   #2   0x785009a827  ([vdso], no debug info)
2026-05-31 10:34:22.689 CEST [6294M] INFO: One or more frames could not be resolved. Install addr2line
2026-05-31 10:34:22.689 CEST [6294M] INFO: (e.g. "apt install binutils" or "apk add binutils") and run:
2026-05-31 10:34:22.690 CEST [6294M] INFO:   addr2line -f -e "/nix/store/i3mgzbm35lsgbc23gyzhv10y2dlp66y7-pihole-ftl-6.6.2/bin/pihole-FTL" 0x7b75b
2026-05-31 10:34:22.690 CEST [6294M] INFO:   addr2line -f -e "/nix/store/i3mgzbm35lsgbc23gyzhv10y2dlp66y7-pihole-ftl-6.6.2/bin/pihole-FTL" 0x7bee3
2026-05-31 10:34:22.690 CEST [6294M] INFO:   addr2line -f -e "linux-vdso.so.1" 0x827
2026-05-31 10:34:22.690 CEST [6294M] INFO: ------ Listing content of directory /dev/shm ------
2026-05-31 10:34:22.690 CEST [6294M] INFO: File Mode User:Group      Size  Filename
2026-05-31 10:34:22.695 CEST [6294M] INFO: rwxrwxrwx root:root       360   .
2026-05-31 10:34:22.696 CEST [6294M] INFO: rwxr-xr-x root:root       380   ..
2026-05-31 10:34:22.702 CEST [6294M] INFO: rw------- pihole:pihole   768k  FTL-6294-recycler
2026-05-31 10:34:22.709 CEST [6294M] INFO: rw------- pihole:pihole     4k  FTL-6294-dns-cache-lookup
2026-05-31 10:34:22.716 CEST [6294M] INFO: rw------- pihole:pihole     4k  FTL-6294-domains-lookup
2026-05-31 10:34:22.728 CEST [6294M] INFO: rw------- pihole:pihole     4k  FTL-6294-clients-lookup
2026-05-31 10:34:22.734 CEST [6294M] INFO: rw------- pihole:pihole   555k  FTL-6294-fifo-log
2026-05-31 10:34:22.742 CEST [6294M] INFO: rw------- pihole:pihole     4k  FTL-6294-per-client-regex
2026-05-31 10:34:22.748 CEST [6294M] INFO: rw------- pihole:pihole    12k  FTL-6294-dns-cache
2026-05-31 10:34:22.755 CEST [6294M] INFO: rw------- pihole:pihole     8k  FTL-6294-overTime
2026-05-31 10:34:22.761 CEST [6294M] INFO: rw------- pihole:pihole   288k  FTL-6294-queries
2026-05-31 10:34:22.769 CEST [6294M] INFO: rw------- pihole:pihole    28k  FTL-6294-upstreams
2026-05-31 10:34:22.775 CEST [6294M] INFO: rw------- pihole:pihole   340k  FTL-6294-clients
2026-05-31 10:34:22.782 CEST [6294M] INFO: rw------- pihole:pihole     4k  FTL-6294-domains
2026-05-31 10:34:22.789 CEST [6294M] INFO: rw------- pihole:pihole    40k  FTL-6294-strings
2026-05-31 10:34:22.795 CEST [6294M] INFO: rw------- pihole:pihole   144   FTL-6294-settings
2026-05-31 10:34:22.802 CEST [6294M] INFO: rw------- pihole:pihole   344   FTL-6294-counters
2026-05-31 10:34:22.808 CEST [6294M] INFO: rw------- pihole:pihole   136   FTL-6294-lock
2026-05-31 10:34:22.808 CEST [6294M] INFO: ---------------------------------------------------
2026-05-31 10:34:22.809 CEST [6294M] INFO: Please also include some lines from above the !!!!!!!!! header.
2026-05-31 10:34:22.809 CEST [6294M] INFO: Thank you for helping us to improve our FTL engine!
2026-05-31 10:34:22.809 CEST [6294M] WARNING: Unable to empty PID file: Permission denied
2026-05-31 10:34:22.813 CEST [6294M] INFO: ########## FTL terminated after 1s 657ms  (code 1)! ##########
```
### Additional context

The crash seems to be related to GCC15, as I am able to workaround the crash using this override:
```
services.pihole-ftl.package = pkgs.pihole-ftl.override {
    stdenv = pkgs.gcc14Stdenv;
};
```
### System metadata

- system: `"aarch64-linux"`
- host os: `Linux 6.12.87, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@averyvigolo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526286
