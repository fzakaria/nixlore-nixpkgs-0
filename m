From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia: resume fails
Date: Sat, 14 Nov 2026 13:52:45 +0000
Message-ID: <588180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588180
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Resuming the system from suspend fails. I only see terminal messages on screen.

### Steps to reproduce

1. press a random key (like enter) to resume the suspended system

### Expected behaviour

system comes back like it was before suspend. it let's me continue my work

### Screenshots

https://github.com/user-attachments/assets/21c9d094-a2a0-48f0-96e0-72a1269b0db2

### Relevant log output
```console
Nov 14 13:51:50 gaming systemd-logind[886]: Watching system buttons on /dev/input/event10 (Valve Software Steam Controller Puck Keyboard)
Nov 14 13:51:50 gaming systemd[1]: Created slice Slice /system/systemd-coredump.
Nov 14 13:51:50 gaming systemd-logind[886]: Watching system buttons on /dev/input/event8 (Valve Software Steam Controller Puck Keyboard)
Nov 14 13:51:50 gaming systemd[1]: Started Process Core Dump (PID 50725/UID 0).
Nov 14 13:51:50 gaming systemd-logind[886]: Watching system buttons on /dev/input/event4 (Valve Software Steam Controller Puck Keyboard)
Nov 14 13:51:50 gaming systemd-logind[886]: Watching system buttons on /dev/input/event1 (Valve Software Steam Controller Puck Keyboard)
Nov 14 13:51:50 gaming systemd-timesyncd[510]: Network configuration changed, trying to establish connection.
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Manifest download: waiting for download to finish
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Manifest download: finished
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Download failed: http error 0 (client-update.steamstatic.com/steam_client_steamrt64)
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] DownloadManifest - exhausted list of download hosts
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] failed to load manifest from buffer.
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Failed to load manifest
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Error: Download failed: http error 0
Nov 14 13:51:50 gaming steam[3241]: [2026-11-14 13:51:50] Saving metrics to disk (/home/davidak/.local/share/Steam/package/steam_client_metrics.bin)
Nov 14 13:51:50 gaming systemd-coredump[50737]: Process 50680 (X) of user 0 dumped core.
                                                
                                                Module libwfb.so without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libGL.so.1 without build-id.
                                                Module libglx.so without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libkeyutils.so.1 without build-id.
                                                Module libkrb5support.so.0 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libcom_err.so.3 without build-id.
                                                Module libk5crypto.so.3 without build-id.
                                                Module libkrb5.so.3 without build-id.
                                                Module libgssapi_krb5.so.2 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libfontenc.so.1 without build-id.
                                                Module libxcvt.so.0 without build-id.
                                                Module libtirpc.so.3 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libXfont2.so.2 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module Xorg without build-id.
                                                Stack trace of thread 50680:
                                                #0  0x00007f20f069eecc __pthread_kill_implementation (libc.so.6 + 0x9eecc)
                                                #1  0x00007f20f064206e raise (libc.so.6 + 0x4206e)
                                                #2  0x00007f20f0629350 abort (libc.so.6 + 0x29350)
                                                #3  0x0000635e5447d58a OsAbort (Xorg + 0x17458a)
                                                #4  0x0000635e54483763 AbortServer (Xorg + 0x17a763)
                                                #5  0x0000635e54484859 FatalError (Xorg + 0x17b859)
                                                #6  0x0000635e5447a5cc OsSigHandler (Xorg + 0x1715cc)
                                                #7  0x00007f20f06421a0 __restore_rt (libc.so.6 + 0x421a0)
                                                #8  0x00007f20e757622f n/a (libnvidia-gpucomp.so.595.71.05 + 0x37622f)
                                                #9  0x00007f20eb4410e2 n/a (libnvidia-gpucomp.so.595.71.05 + 0x42410e2)
                                                #10 0x00007f20e7514013 n/a (libnvidia-gpucomp.so.595.71.05 + 0x314013)
                                                #11 0x00007f20f17e855d _dl_init (ld-linux-x86-64.so.2 + 0x655d)
                                                #12 0x00007f20f17e452d _dl_catch_exception (ld-linux-x86-64.so.2 + 0x252d)
                                                #13 0x00007f20f17ef8f9 dl_open_worker (ld-linux-x86-64.so.2 + 0xd8f9)
                                                #14 0x00007f20f17e4486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                                                #15 0x00007f20f17efd3a _dl_open (ld-linux-x86-64.so.2 + 0xdd3a)
                                                #16 0x00007f20f0698c24 dlopen_doit (libc.so.6 + 0x98c24)
                                                #17 0x00007f20f17e4486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                                                #18 0x00007f20f17e45d9 _dl_catch_error (ld-linux-x86-64.so.2 + 0x25d9)
                                                #19 0x00007f20f0698693 _dlerror_run (libc.so.6 + 0x98693)
                                                #20 0x00007f20f0698ceb dlopen@GLIBC_2.2.5 (libc.so.6 + 0x98ceb)
                                                #21 0x0000635e544bbf74 LoaderOpen (Xorg + 0x1b2f74)
                                                #22 0x0000635e544bd22f LoadModule (Xorg + 0x1b422f)
                                                #23 0x0000635e544bdb09 LoadSubModule (Xorg + 0x1b4b09)
                                                #24 0x0000635e544a3adc xf86LoadSubModule (Xorg + 0x19aadc)
                                                #25 0x00007f20efe18c34 n/a (nvidia_drv.so + 0x218c34)
                                                ELF object binary architecture: AMD x86-64
Nov 14 13:51:50 gaming systemd[1]: systemd-coredump@0-4097-50725_50726-0.service: Deactivated successfully.
Nov 14 13:51:50 gaming systemd[1]: systemd-coredump@0-4097-50725_50726-0.service: Consumed 103ms CPU time over 134ms wall clock time, 18.2M memory peak, 1.1M read from disk, 1.6M written to disk.
Nov 14 13:51:50 gaming acpid[853]: client connected from 50770[0:0]
Nov 14 13:51:50 gaming acpid[853]: 1 client rule loaded
Nov 14 13:51:50 gaming systemd-coredump[50789]: Process 50770 (X) of user 0 terminated abnormally with signal 6/ABRT, processing...
Nov 14 13:51:50 gaming systemd[1]: Started Process Core Dump (PID 50789/UID 0).
Nov 14 13:51:50 gaming systemd-timesyncd[510]: Network configuration changed, trying to establish connection.
```
Full log: [nixos-resume.txt.zip](https://github.com/user-attachments/files/34858610/nixos-resume.txt.zip)

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.62, NixOS, 26.05 (Yarara), 26.05.13936.ac588ef1c914`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/his2120jv98y9c6w72h7g4mg90i1f08n-nixos-26.05/nixos`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588180
