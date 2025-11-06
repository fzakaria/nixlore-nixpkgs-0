From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Thu, 06 Nov 2025 03:14:25 +0000
Message-ID: <458797.c3494678951@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3494678951
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexfmpe Thanks for your help! I've built it with Rosetta. Here’s the error message on `x86_64-darwin`:
```sh
> nix log /nix/store/kyl4kf4zi6la53g6b602abj13xmy661b-ispc-1.28.2.drv | grep ".ispc failed" -B2 -A5
Running:  ./tests/func-tests/ptr-null-func-arg.ispc.run
Running: /nix/var/nix/builds/nix-34069-4230430288/source/build/bin/ispc  -I /nix/var/nix/builds/nix-34069-4230430288/source/tests --pic --woff /nix/var/nix/builds/nix-34069-4230430288/source/tests/func-tests/1546.ispc -o ./tests/func-tests/1546.ispc.o --arch=x86-64 --target=sse2-i32x4 -DTEST_SIG=1 -O2 -h /nix/var/nix/builds/nix-34069-4230430288/source/tests/func-tests/1546.ispc.h
Compilation of test ./tests/func-tests/round-float16-uniform.ispc failed            
Undefined symbols for architecture x86_64:
  "_roundevenf", referenced from:
      _f_f___un_3C_unf_3E_un_3C_unf_3E_ in round-float16-uniform.ispc.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
--
Running: clang++ -O2 -I tests/ -m64 tests/test_static.cpp -DTEST_SIG=0 -DTEST_WIDTH=4 ./tests/func-tests/test-23.ispc.o -o ./tests/func-tests/test-23.ispc.run -fPIE -DTEST_HEADER="</nix/var/nix/builds/nix-34069-4230430288/source/tests/func-tests/test-23.ispc.h>"
Running: /nix/var/nix/builds/nix-34069-4230430288/source/build/bin/ispc  -I /nix/var/nix/builds/nix-34069-4230430288/source/tests --pic --woff /nix/var/nix/builds/nix-34069-4230430288/source/tests/func-tests/struct-forward-decl.ispc -o ./tests/func-tests/struct-forward-decl.ispc.o --arch=x86-64 --target=sse2-i32x4 -DTEST_SIG=1 -O2 -h /nix/var/nix/builds/nix-34069-4230430288/source/tests/func-tests/struct-forward-decl.ispc.h
Compilation of test ./tests/func-tests/round-float16-varying.ispc failed            
Undefined symbols for architecture x86_64:
  "_roundevenf", referenced from:
      _f_f___un_3C_unf_3E_un_3C_unf_3E_ in round-float16-varying.ispc.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
I also tried switching to LLVM 19, but that didn’t fix the issue on x86_64-darwin. I found a similar issue (ispc/ispc#3529), so we might be able to just skip these tests on `x86_64-darwin`.
