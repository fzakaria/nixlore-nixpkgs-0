From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: cannot login
Date: Tue, 10 Mar 2026 18:31:58 +0000
Message-ID: <498307.c4033575052@nixpkgs.nixlore.dev>
In-Reply-To: <498307@nixpkgs.nixlore.dev>
References: <498307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498307#issuecomment-4033575052
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having same issue, and I find that there is dynamic downloaded so, which might cause issues:
>
> ```
> ldd ~/.config/BambuStudio/plugins/libbambu_networking.so
> ```
I had such output:
```shell
$  ldd ~/.config/BambuStudio/plugins/libbambu_networking.so
ldd: warning: you do not have execution permission for `/home/rokokol/.config/BambuStudio/plugins/libbambu_networking.so'
	linux-vdso.so.1 (0x00007fecc808e000)
	libpthread.so.0 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libpthread.so.0 (0x00007fecc8081000)
	libstdc++.so.6 => not found
	libdl.so.2 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libdl.so.2 (0x00007fecc807c000)
	libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007fecc6e00000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007fecc8090000)
	libz.so.1 => not found
	libm.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007fecc7108000)
	libgcc_s.so.1 => /nix/store/r7vdyf8pwlqsgd5ydak9fmq3q1i5nm3m-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x00007fecc804d000)
```
However, when I add `stdenv.cc.cc` аnd `zlib` to nix-ld, it does not help. Then I tried
```shell
nix-shell -p patchelf stdenv.cc.cc.lib zlib --run '
  GCC_LIB=$(nix-build "<nixpkgs>" -A stdenv.cc.cc.lib --no-out-link)/lib
  Z_LIB=$(nix-build "<nixpkgs>" -A zlib --no-out-link)/lib 
  patchelf --set-rpath "$GCC_LIB:$Z_LIB" ~/.config/BambuStudio/plugins/libbambu_networking.so
'
```
And it fixed the missing libraries:
```shell
$  ldd ~/.config/BambuStudio/plugins/libbambu_networking.so
ldd: warning: you do not have execution permission for `/home/rokokol/.config/BambuStudio/plugins/libbambu_networking.so'
	linux-vdso.so.1 (0x00007f2f3421c000)
	libpthread.so.0 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libpthread.so.0 (0x00007f2f3420f000)
	libstdc++.so.6 => /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007f2f32e00000)
	libdl.so.2 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libdl.so.2 (0x00007f2f3420a000)
	libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007f2f32a00000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007f2f3421e000)
	libz.so.1 => /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1 (0x00007f2f341ec000)
	libm.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007f2f340f2000)
	libgcc_s.so.1 => /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f2f340c5000)
```
Nevertheless, I still cannot log in with the same issues
