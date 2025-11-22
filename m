From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd/initrd: warning for satisfying dependencies
Date: Sat, 22 Nov 2025 01:16:02 +0000
Message-ID: <463894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463894
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled `boot.initrd.systemd.enable`, because I wanted to try out the perlless activation stuff. However, doing so came with a warning on rebuild:

```
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libnss_files.so.2"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/lg2d61sdx975f1brx00bc9fahj2hvr2a-kbd-2.9.0/bin/setfont"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/lg2d61sdx975f1brx00bc9fahj2hvr2a-kbd-2.9.0/bin/loadkeys"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libc.so.6"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libdl.so.2"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libm.so.6"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libm.so.6"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libpthread.so.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/lg2d61sdx975f1brx00bc9fahj2hvr2a-kbd-2.9.0/lib/libkbdfile.so.1.0.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/lg2d61sdx975f1brx00bc9fahj2hvr2a-kbd-2.9.0/lib/libkeymap.so.1.0.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/l1q4cdis5blgij8ac1cwwmxgm4kl62ab-gcc-14.3.0-libgcc/lib/libgcc_s.so.1"
initrd-linux> Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/l1q4cdis5blgij8ac1cwwmxgm4kl62ab-gcc-14.3.0-libgcc/lib/libgcc_s.so.1"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/7p6xwm1aip6s2p6y6iz1i5qj23ycvx04-libidn2-2.3.8/lib/libidn2.so.0.4.0"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libresolv.so.2"
initrd-linux> Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/4hym1sjgn93x4m0jvnsk473559vi3hrj-libunistring-1.4.1/lib/libunistring.so.5.2.1"
```
I don't have the time to look deeply into this, or I would debug further. There are a few other issues, such as #399281, which have similar warnings - but those are specifically for other filesystems, and I wanted to get something up for `boot.initrd.systemd.enable` specifically. These can all be moved to a mega-issue if it's discovered that there's a single cause.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463894
