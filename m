From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.1.0 -> 8.2.0
Date: Fri, 13 Mar 2026 14:19:04 +0000
Message-ID: <499052.c4055463040@nixpkgs.nixlore.dev>
In-Reply-To: <499052@nixpkgs.nixlore.dev>
References: <499052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499052#issuecomment-4055463040
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we sure that it's using the nixpkgs boringssl with these changes? How do we verify that?

boringssl currently only produces a static library in nixpkgs (I've been trying to address this in the package, but wasn't as trivial as I hoped). The next best thing I guess is removing the vendored source in `postPatch` and test if it still works.

Edit: draft PR in #499613, appears to work fine with signal-desktop on Linux
Edit 2: built this PR on top of the shared boringssl PR and its indeed linking against the nixpkgs boringssl:

```
❯ ldd result/share/signal-desktop/app.asar.unpacked/node_modules/@signalapp/libsignal-client/prebuilds/linux-x64/@signalapp+libsignal-client.node
ldd: warning: you do not have execution permission for `result/share/signal-desktop/app.asar.unpacked/node_modules/@signalapp/libsignal-client/prebuilds/linux-x64/@signalapp+libsignal-client.node'
        linux-vdso.so.1 (0x00007f16314bb000)
        libcrypto.so => /nix/store/15pzl0ycrzz2i8ff489nmc9bb7l98p4r-boringssl-0.20260211.0/lib/libcrypto.so (0x00007f162fa00000)
        libssl.so => /nix/store/15pzl0ycrzz2i8ff489nmc9bb7l98p4r-boringssl-0.20260211.0/lib/libssl.so (0x00007f162fd73000)
        libgcc_s.so.1 => /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f1631486000)
        libm.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007f162fc7b000)
        libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007f162f600000)
        /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007f16314bd000)
        libstdc++.so.6 => /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007f162f200000)
```
