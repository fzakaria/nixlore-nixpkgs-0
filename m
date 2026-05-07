From: "jungfred" <jungfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qttools: Crash notification after user login
Date: Thu, 07 May 2026 14:30:06 +0000
Message-ID: <517705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517705
X-GitHub-Login: jungfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After boot and first login, I always immediately get a desktop notification about this crash:
"/nix/store/...-qttools-6.11.0/bin/qdbus has encountered a fatal error and was closed."
(See screenshot attached).

When i click on 'Details' it opens the crashed processes viewer with following text:
```
           PID: 6937 (qdbus)
           UID: 1000 (thomas)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2026-05-07 15:32:54 CEST (19s ago)
  Command Line: /run/current-system/sw/bin/qdbus --literal org.kde.ksystemstats1 /org/kde/ksystemstats1 org.kde.ksystemstats1.allSensors
    Executable: /nix/store/r7ql268kllgllx5l3sby2mzf689y042j-qttools-6.11.0/bin/qdbus
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-plasmashell.service
          Unit: user@1000.service
     User Unit: plasma-plasmashell.service
         Slice: user-1000.slice
     Owner UID: 1000 (thomas)
       Boot ID: 9532ae9899cc4fae83754ef349b36a0b
    Machine ID: 52cab3d7302e4aa7a9a331d6ccce8bd5
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.qdbus.1000.9532ae9899cc4fae83754ef349b36a0b.6937.1778160774000000.zst (present)
  Size on Disk: 229.6K
       Message: Process 6937 (qdbus) of user 1000 dumped core.
                
                Module libgomp.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libz.so.1 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Stack trace of thread 6937:
                #0  0x0000764ce72df7d3 _ZN9QMetaType18unregisterMetaTypeES_.cold (libQt6Core.so.6 + 0xdf7d3)
                #1  0x0000764ce7aeafda _ZZL23registerComplexDBusTypeRK10QByteArrayEN4HashD2Ev (libQt6DBus.so.6 + 0x79fda)
                #2  0x0000764ce6a450d1 __run_exit_handlers (libc.so.6 + 0x450d1)
                #3  0x0000764ce6a451ae exit (libc.so.6 + 0x451ae)
                #4  0x0000764ce6a2b28c __libc_start_call_main (libc.so.6 + 0x2b28c)
                #5  0x0000764ce6a2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #6  0x000060c10cce2965 _start (/nix/store/r7ql268kllgllx5l3sby2mzf689y042j-qttools-6.11.0/bin/qdbus + 0x8965)
                
                Stack trace of thread 6938:
                #0  0x0000764ce6aa6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x0000764ce6a9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x0000764ce6a9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x0000764ce6b17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x0000764ce6d05278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x0000764ce6d05a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x0000764ce7712d0d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x512d0d)
                #7  0x0000764ce73c99ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c99ab)
                #8  0x0000764ce74fa375 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fa375)
                #9  0x0000764ce7ab6bc1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45bc1)
                #10 0x0000764ce75b9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #11 0x0000764ce6a9dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x0000764ce6b2563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64

```
I think this issue causes my games to crash occasionally, because this notification appears when a game crashed.

### Steps to reproduce

1. Boot
2. Login with automated userlogin enabled (services.displayManager.autoLogin.enable = true;)
3. Crash notification appears automatically after few seconds.

### Expected behaviour

Login to desktop without crash notification.

### Screenshots

https://github.com/user-attachments/assets/e6a08a62-5660-4a46-b44a-e4c4ef6a4379

### Relevant log output
```console

```
### Additional context

Plasma-Login-Manager instead of sddm
KDE Plasma Version: 6.6.4
KDE Frameworks Version: 6.25.0
Qt Version: 6.11.0
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 5700X3D 8-Core Processor
Memory: 32 GiB of RAM (31,3 GiB usable)
Graphics Processor: AMD Radeon RX 7800 XT

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05pre992384.549bd84d6279`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8ywvn5k9zc12c40rql9q8x1vpjg6dfnf-nixos/nixos`

### Notify maintainers

@NickCao

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517705
