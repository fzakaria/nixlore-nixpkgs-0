From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build for Glibc
Date: Mon, 03 Nov 2025 09:57:09 +0000
Message-ID: <458027.c3479713610@nixpkgs.nixlore.dev>
In-Reply-To: <458027@nixpkgs.nixlore.dev>
References: <458027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458027#issuecomment-3479713610
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glibc valgrind works again, but picking *all* changes of valgrind to master, i still get musl fails:
```
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o bug279698 bug279698.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o insn-bsfl insn-bsfl.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o insn-pmovmskb insn-pmovmskb.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o rh2257546_128 rh2257546_128.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o xor-undef-amd64 xor-undef-amd64.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o rh2257546_256 rh2257546_256.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o insn-pcmpistri insn_pcmpistri-insn-pcmpistri.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64  -no-pie -Wno-uninitialized    -o bug492210 bug492210-bug492210.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64  -no-pie -Wno-uninitialized    -o shr_edx shr_edx-shr_edx.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o bt_everything bt_everything.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64  -no-pie    -o fxsave-amd64 fxsave_amd64-fxsave-amd64.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64  -O -ffast-math -mfpmath=387 -mfancy-math-387    -o more_x87_fp more_x87_fp-more_x87_fp.o -lm
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o sh-mem-vec128 sh-mem-vec128.o
gcc -Winline -Wall -Wshadow -Wno-long-long -g -fno-stack-protector   -m64     -o xsave-avx xsave-avx.o
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: /nix/store/ma84bbb2xmsqacgqaqw6py52mray506i-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-musl/14.3.0/crtbegin.o: relocation R_X86_>
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: /nix/store/ma84bbb2xmsqacgqaqw6py52mray506i-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-musl/14.3.0/crtbegin.o: relocation R_X86_>
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: failed to set dynamic section sizes: bad value
make[5]: *** [Makefile:875: bug492210] Error 1
make[5]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[5]: *** [Makefile:919: shr_edx] Error 1
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: /nix/store/ma84bbb2xmsqacgqaqw6py52mray506i-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-musl/14.3.0/crtbegin.o: relocation R_X86_>
/nix/store/0blg6aq3cg1acbd7jh4r8l8yfgqiaids-binutils-2.44/bin/ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
make[5]: *** [Makefile:879: fxsave-amd64] Error 1
make[5]: Leaving directory '/build/valgrind-3.26.0/memcheck/tests/amd64'
make[4]: *** [Makefile:1152: check-am] Error 2
make[4]: Leaving directory '/build/valgrind-3.26.0/memcheck/tests/amd64'
make[3]: *** [Makefile:4724: check-recursive] Error 1
make[3]: Leaving directory '/build/valgrind-3.26.0/memcheck/tests'
make[2]: *** [Makefile:1491: check-recursive] Error 1
make[2]: Leaving directory '/build/valgrind-3.26.0/memcheck'
make[1]: *** [Makefile:938: check-recursive] Error 1
make[1]: Leaving directory '/build/valgrind-3.26.0'
make: *** [Makefile:1244: check] Error 2
```

Seems that one is fallout from https://github.com/NixOS/nixpkgs/commit/e7fbed853bed8e57eef7aee93dafa955dd9a321f ?
