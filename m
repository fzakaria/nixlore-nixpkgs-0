From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ckb-next 0.6.2 [missing dbusmenu-qt5, breaking change in last 24h]
Date: Fri, 19 Sep 2025 04:07:29 +0000
Message-ID: <444209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444209
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build .#ckb-next `



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307662048

### Relevant log output

```console
error: builder for '/nix/store/7i5wf9bpjvyrsxazc1plnx7wagjr1khw-ckb-next-0.6.2.drv' failed with exit code 1;
       last 25 log lines:
       > -- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST - Failed
       > -- Found Iconv: /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so
       > -- Checking for module 'libudev'
       > --   Found libudev, version 257
       > -- Found UDEV: /nix/store/8lxn5385zrbgamkn3gs0gih2lwgcz91g-systemd-minimal-libs-257.8/lib/libudev.so
       > -- systemd detected
       > -- Generating and importing ckb-next-daemon.service (systemd)
       > -- Found PulseAudio: /nix/store/va8sjs77hq1sn2rk1lzxw4b4qiz1azzd-libpulseaudio-17.0/lib/libpulse.so
       > -- Found ZLIB: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib/libz.so (found version "1.3.1")
       > -- Found QuaZip: QuaZip::QuaZip
       > -- Using Qt5
       > -- Found PkgConfig: /nix/store/05h9vfzhqf7l6w1xczixici2ldw9y788-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
       > -- Checking for module 'xcb'
       > --   Found xcb, version 1.17.0
       > -- Checking for module 'xcb-ewmh'
       > --   Found xcb-ewmh, version 0.4.2
       > -- Checking for module 'xcb-screensaver'
       > --   Found xcb-screensaver, version 1.17.0
       > -- Could NOT find dbusmenu-qt5 (missing: dbusmenu-qt5_DIR)
       > CMake Error at src/gui/CMakeLists.txt:329 (message):
       >   dbusmenu-qt5 was not found.  Either install it or pass -DUSE_DBUS_MENU=0 to
       >   fall back to the default Qt tray icon.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/7i5wf9bpjvyrsxazc1plnx7wagjr1khw-ckb-next-0.6.2.drv
```

### Additional context

Likely due to removal of qt5 components
I think the missing package is `libdbusmenu-qt`.
Breaking change in last 24 hours on unstable.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250916.8d4ddb1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ckrzbxnf6ml6mc0q9fynn3cc4fsm4al9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444209
