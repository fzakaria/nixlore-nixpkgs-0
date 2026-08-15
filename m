From: "BrycensRanch" <BrycensRanch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapx: init at 0.4.0
Date: Sat, 15 Aug 2026 20:46:23 +0000
Message-ID: <505537.c5304160536@nixpkgs.nixlore.dev>
In-Reply-To: <505537@nixpkgs.nixlore.dev>
References: <505537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505537#issuecomment-5304160536
X-GitHub-Login: BrycensRanch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Fedora KDE 46 x86_64; works, kind of

https://github.com/user-attachments/assets/ff811015-1620-4f9e-ab74-3196c85ae7a2

OCR is broken because of a missing dependency, likely from libonnxruntime*.so not being patched.
```
❯ ldd /nix/store/dfnq4ygsr6rv1dg2iaxmpkym6am1y189-snapx-0.4.0/lib/snapx/libonnx
libonnxruntime_providers_shared.so* libonnxruntime.so*

~ via ❄️  impure (shell)
❯ ldd /nix/store/dfnq4ygsr6rv1dg2iaxmpkym6am1y189-snapx-0.4.0/lib/snapx/libonnxruntime.so
	linux-vdso.so.1 (0x00007f98826a8000)
	libdl.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libdl.so.2 (0x00007f988269b000)
	librt.so.1 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/librt.so.1 (0x00007f9882696000)
	libpthread.so.0 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libpthread.so.0 (0x00007f9882691000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libm.so.6 (0x00007f9882599000)
	libgcc_s.so.1 => /nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x00007f988256a000)
	libc.so.6 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libc.so.6 (0x00007f9880c00000)
	/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib64/ld-linux-x86-64.so.2 (0x00007f98826aa000)

~ via ❄️  impure (shell)
❯ ldd /nix/store/dfnq4ygsr6rv1dg2iaxmpkym6am1y189-snapx-0.4.0/lib/snapx/avifenc
	linux-vdso.so.1 (0x00007ff82fc5a000)
	libicui18n.so => /nix/store/q34rjcffjcmhbnsx8nd6w0i2xamz66i3-icu4c-76.1/lib/libicui18n.so (0x00007ff82ec00000)
	libicuuc.so => /nix/store/q34rjcffjcmhbnsx8nd6w0i2xamz66i3-icu4c-76.1/lib/libicuuc.so (0x00007ff82e800000)
	libssl.so => /nix/store/g7lir5wb7g1a31szgw6n5wa0kbsq04zd-openssl-3.6.0/lib/libssl.so (0x00007ff82eae7000)
	libz.so => /nix/store/ri9paa3mri4kqakljak8ldvbcp7lpmif-zlib-1.3.1/lib/libz.so (0x00007ff82fc34000)
	libm.so.6 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libm.so.6 (0x00007ff82e708000)
	libstdc++.so.6 => /nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007ff82e400000)
	libgcc_s.so.1 => /nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007ff82fc05000)
	libc.so.6 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libc.so.6 (0x00007ff82e000000)
	libicudata.so.76 => /nix/store/q34rjcffjcmhbnsx8nd6w0i2xamz66i3-icu4c-76.1/lib/libicudata.so.76 (0x00007ff82c000000)
	libpthread.so.0 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libpthread.so.0 (0x00007ff82fbfe000)
	/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/ld-linux-x86-64.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib64/ld-linux-x86-64.so.2 (0x00007ff82fc5c000)
	libcrypto.so.3 => /nix/store/g7lir5wb7g1a31szgw6n5wa0kbsq04zd-openssl-3.6.0/lib/libcrypto.so.3 (0x00007ff82b800000)
	libdl.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libdl.so.2 (0x00007ff82fbf9000)
```
Could be fixed by removing prebuilt binaries `libonnxruntime*.so`, `avif*`, and adding `libavif` & `onnxruntime` (MUST be version 1.23.2; I've never tested mismatched libraries) as runtime dependencies.

SnapX on Nix seems to work ok.

Right-clicking screenshots on the main window, for some reason, doesn't work. I don't see any errors in the console about it.
The system tray actions work.
Screenshotting works.
QR Code generation works.
Getting images from the clipboard works.
Uploading works.
Debug log works.

As for SnapX not working on Niri, I've never tested Niri before on any platform :p
