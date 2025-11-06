From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: include dir / idirafter ordering confusion
Date: Thu, 06 Nov 2025 09:53:11 +0000
Message-ID: <442465.c3496256860@nixpkgs.nixlore.dev>
In-Reply-To: <442465@nixpkgs.nixlore.dev>
References: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465#issuecomment-3496256860
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here is what cc-wrapper outputs with `NIX_DEBUG=1` when compiling a C++ file with clang and a C library (zlib) on my machine.
```console
$ NIX_DEBUG=1 clang++ -o test -c test.cc
HARDENING: disabled flags: pacret pie fortify3 shadowstack strictflexarrays3 strictflexarrays1 glibcxxassertions nostrictaliasing trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stack-clash-protection
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang++:
  -fPIC
  -fstack-clash-protection
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -O2
  -U_FORTIFY_SOURCE
  -fwrapv
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang++:
  -o
  test.o
  -c
  test.cc
extra flags after to /nix/store/49aj2pqs10jkr5lf3ds87iynqp1v98k8-clang-21.1.1/bin/clang++:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=2
  -B/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/
  -idirafter
  /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include
  -fmacro-prefix-map=/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include
  -B/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0
  --gcc-toolchain=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0
  -B/nix/store/d9vzxkjy9ywv31632m1md3ahw4fqjnjh-clang-21.1.1-lib/lib
  -nostdlibinc
  -resource-dir=/nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/resource-root
  -frandom-seed=s0hic1kxz9
  -isystem
  /nix/store/6fqij3sy1mlsnq1n679bzbl5bkqs7yvk-zlib-1.3.1-dev/include
  -isystem
  /nix/store/6fqij3sy1mlsnq1n679bzbl5bkqs7yvk-zlib-1.3.1-dev/include
  -isystem
  /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0
  -fmacro-prefix-map=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0
  -isystem
  /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu
  -fmacro-prefix-map=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu
```
The problem appears to be that the libc include directories are added using `-idirafter` flags and those flags are appended to the original flags instead of being prepended. This is because those flags are added to `NIX_CFLAGS_COMPILE_@suffixSalt@` instead of `NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@`.

A possible fix could be to add those flags to `NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@`, but I feel like a better way would be to use `-isystem` flags instead of `-idirafter` flags for the libc include directories and add them to the end of `NIX_CFLAGS_COMPILE_@suffixSalt@`. This way, cc-wrapper would only ever use `isystem` which I feel like would be easier to understand and less error prone.

I don't know the reasons for adding the libc include directories using `idirafter` instead of `isystem` in the first place. It is this way since commit 72822ebbc01c86d148889c3c34c2babd10bd36bb. That commit says that the libc include directories needs to be searched after the C++ standard library include directories, but that would also be doable by using `isystem` and changing the order of the flags. It would require changing the cc-wrapper a bit though because currently, the C++ standard library flags are always added after the libc flags as explained in the following comment:
https://github.com/NixOS/nixpkgs/blob/e92abfa93c543be36492d89ad6f5013f359502d8/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L143-L170

Cc @tjni.
