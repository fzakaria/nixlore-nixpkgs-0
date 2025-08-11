From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Mon, 11 Aug 2025 17:55:22 +0000
Message-ID: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Somewhat similar to #390737 which @K900 looks to have fixed last time around, but different stack trace for this one:

```
Aug 11 10:07:18 richese systemd[1]: Starting Display Manager...
Aug 11 10:07:18 richese systemd[1]: Started Display Manager.
Aug 11 10:07:21 richese systemd-coredump[1652]: Process 1635 (X) of user 0 dumped core.

                                                Module /nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg without build-id.
                                                Module libshadowfb.so without build-id.
                                                Module libvgahw.so without build-id.
                                                Module vmware_drv.so without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libGL.so.1 without build-id.
                                                Module libglx.so without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libfontenc.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libXfont2.so.2 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module libxcvt.so.0 without build-id.
                                                Module libunwind.so.8 without build-id.
                                                Stack trace of thread 1635:
                                                #0  0x00007f2058379f3c __pthread_kill_implementation (libc.so.6 + 0x9cf3c)
                                                #1  0x00007f205831e90e raise (libc.so.6 + 0x4190e)
                                                #2  0x00007f2058305942 abort (libc.so.6 + 0x28942)
                                                #3  0x00000000005d972a OsAbort (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1d972a)
                                                #4  0x00000000005df7f3 AbortServer (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1df7f3)
                                                #5  0x00000000005e08e3 FatalError (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1e08e3)
                                                #6  0x00000000005d67c1 OsSigHandler (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x1d67c1)
                                                #7  0x00007f205831e9c0 __restore_rt (libc.so.6 + 0x419c0)
                                                #8  0x00007f205845cb49 __memset_avx2_unaligned_erms (libc.so.6 + 0x17fb49)
                                                #9  0x00007f2057cee5b9 VMWAREScreenInit (vmware_drv.so + 0x75b9)
                                                #10 0x0000000000447c5e AddScreen (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x47c5e)
                                                #11 0x000000000048facc InitOutput (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x8facc)
                                                #12 0x000000000044beb9 dix_main (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x4beb9)
                                                #13 0x00007f20583074d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #14 0x00007f205830759b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #15 0x00000000004334c5 _start (/nix/store/pfab1nmqj0zlv8l6hsp43v269x3sgkzq-xorg-server-21.1.18/bin/Xorg + 0x334c5)
                                                ELF object binary architecture: AMD x86-64
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Failed with result 'exit-code'.
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Consumed 2.536s CPU time, 23.6M memory peak, 19.4M read from disk.
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Triggering OnFailure= dependencies.
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Failed to enqueue OnFailure=plymouth-quit.service job, ignoring: Unit plymouth-quit.service not found.
Aug 11 10:07:21 richese systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
```

I think the Mesa 25.2.0 update might have been the thing that broke it.

### Steps to reproduce

Install latest unstable.

### Expected behaviour

Working display maanger.

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.9, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`
```

### Notify maintainers

@svanderburg @FriedrichAltheide

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432883
