From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 23:00:40 +0000
Message-ID: <511775.c4284805652@nixpkgs.nixlore.dev>
In-Reply-To: <511775@nixpkgs.nixlore.dev>
References: <511775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511775#issuecomment-4284805652
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that without libsodium as an explicit dependency, the binary does not run:

```
$ ldd /nix/store/wqb630m2gkn7lfxjbabjp76l640dpf1g-bitcoind-31.0/bin/bitcoind
        linux-vdso.so.1 (0x00007f2a1478f000)
        libzmq.so.5 => /nix/store/ygb5br4wad3jxb9b63issspfk2854vgl-zeromq-4.3.5/lib/libzmq.so.5 (0x00007f2a14690000)
        libsodium.so.26 => not found
        librt.so.1 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/librt.so.1 (0x00007f2a1468b000)
        libevent_core-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_core-2.1.so.7 (0x00007f2a14653000)
        libevent_extra-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_extra-2.1.so.7 (0x00007f2a1462d000)
        libevent_pthreads-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_pthreads-2.1.so.7 (0x00007f2a14626000)
        libevent-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent-2.1.so.7 (0x00007f2a137a8000)
        /nix/store/yvh4iy0ab95dq2p6cfm1xfvs6j9m0gxy-sqlite-3.51.2/lib/libsqlite3.so (0x00007f2a1360c000)
        libstdc++.so.6 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007f2a13200000)
        libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007f2a13514000)
        libgcc_s.so.1 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f2a134e7000)
        libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007f2a12e00000)
        /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007f2a14791000)
        libsodium.so.26 => /nix/store/g5y56dzvxlj4j4a98bmqlchvx0bhcv1v-libsodium-1.0.21-unstable-2026-02-11/lib/libsodium.so.26 (0x00007f2a13173000)
        libz.so.1 => /nix/store/2kdz3m7ic8w226pcvkz1dlg169v91p6a-zlib-1.3.2/lib/libz.so.1 (0x00007f2a134c8000)
        libpthread.so.0 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libpthread.so.0 (0x00007f2a1461d000)
```

Notice `libsodium.so.26` is listed twice: once as `not found` and again correctly.

For comparison here is the result for bitcoin-30.2:

```
$ ldd /nix/store/krkwhl59n6lkw4yijnnk2kr8i4bjr7pk-bitcoind-30.2/bin/bitcoind
        linux-vdso.so.1 (0x00007f623f389000)
        libzmq.so.5 => /nix/store/ygb5br4wad3jxb9b63issspfk2854vgl-zeromq-4.3.5/lib/libzmq.so.5 (0x00007f623f28a000)
        libsodium.so.26 => /nix/store/g5y56dzvxlj4j4a98bmqlchvx0bhcv1v-libsodium-1.0.21-unstable-2026-02-11/lib/libsodium.so.26 (0x00007f623e573000)
        librt.so.1 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/librt.so.1 (0x00007f623f285000)
        libevent_core-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_core-2.1.so.7 (0x00007f623f24d000)
        libevent_extra-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_extra-2.1.so.7 (0x00007f623e54d000)
        libevent_pthreads-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent_pthreads-2.1.so.7 (0x00007f623f246000)
        libevent-2.1.so.7 => /nix/store/klcl5s3b8bmdspsqy7fs9jsqd3w98ms4-libevent-2.1.12/lib/libevent-2.1.so.7 (0x00007f623e4f5000)
        /nix/store/yvh4iy0ab95dq2p6cfm1xfvs6j9m0gxy-sqlite-3.51.2/lib/libsqlite3.so (0x00007f623e359000)
        libstdc++.so.6 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007f623e000000)
        libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007f623df08000)
        libgcc_s.so.1 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f623e32c000)
        libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007f623dc00000)
        /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007f623f38b000)
        libpthread.so.0 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libpthread.so.0 (0x00007f623f23f000)
        libz.so.1 => /nix/store/2kdz3m7ic8w226pcvkz1dlg169v91p6a-zlib-1.3.2/lib/libz.so.1 (0x00007f623e30d000)
```

I still advocate for merging #474827 which also fixes this issue ... which I see @prusnak has done while I was typing out this comment
