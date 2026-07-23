From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Thu, 23 Jul 2026 09:57:12 +0000
Message-ID: <544808.c5057051529@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5057051529
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue, libvips got bumped to a version that's no longer being patchelf'ed:
```console
> lddtree ./result/opt/fastmail/app.asar.unpacked/node_modules/@img/sharp-linux-x64/lib/sharp-linux-x64-0.35.3.node
./result/opt/fastmail/app.asar.unpacked/node_modules/@img/sharp-linux-x64/lib/sharp-linux-x64-0.35.3.node (interpreter => None)
    libvips-cpp.so.8.18.3 => /nix/store/qkpqwzg25nxi314vzbml1aq2vsam1laa-fastmail-desktop-1.5.1/opt/fastmail/app.asar.unpacked/node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.8.18.3
        libresolv.so.2 => None
        libdl.so.2 => None
    libstdc++.so.6 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libstdc++.so.6
    libm.so.6 => /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libm.so.6
    libgcc_s.so.1 => /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libgcc_s.so.1
    libpthread.so.0 => None
    libc.so.6 => None
    ld-linux-x86-64.so.2 => None
```

`LD_DEBUG=all ./result/bin/fastmail` also freezes once libvips tries to get loaded.

`nix-locate libvips-cpp.so.8.18.3` shows that `zipline` somehow has that .so file via building it from source (https://github.com/NixOS/nixpkgs/pull/495774)
