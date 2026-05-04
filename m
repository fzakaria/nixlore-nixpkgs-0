From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambamba: fix build on Linux
Date: Mon, 04 May 2026 14:54:40 +0000
Message-ID: <516532.c4372059704@nixpkgs.nixlore.dev>
In-Reply-To: <516532@nixpkgs.nixlore.dev>
References: <516532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516532#issuecomment-4372059704
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516532`
Commit: [`5d9ad169c3cd028376e2dde13fd73c0514512c60`](https://github.com/NixOS/nixpkgs/commit/5d9ad169c3cd028376e2dde13fd73c0514512c60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d9ad169c3cd028376e2dde13fd73c0514512c60..pull/516532/head))
Merge: [`5f8c7fcbd9ee12ec4a3e38381740e4b55331a460`](https://github.com/NixOS/nixpkgs/commit/5f8c7fcbd9ee12ec4a3e38381740e4b55331a460)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25325715551

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sambamba

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sambamba

---

Error logs: `x86_64-darwin`

sambamba
<pre>  void write(cdouble x) { writeExact(&amp;x, x.sizeof); }
                     ^
BioD/contrib/undead/stream.d(1121): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
  void write(creal x) { writeExact(&amp;x, x.sizeof); }
                   ^
BioD/contrib/undead/doformat.d(494): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
        creal vcreal;
              ^
BioD/contrib/undead/doformat.d(449): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
        return *cast(T*)skipArg(typeid(T));
                                ^
19 deprecation warnings omitted, use `-verrors=0` to show all
linking...
ldc2 -wi -I. -I./BioD:./BioD/contrib/msgpack-d/src -g -J. -O3 -release -enable-inlining -boundscheck=off -L=-flto=full -of=bin/sambamba-1.0.1 bin/sambamba-1.0.1.o  -L-lz -L-llz4
Warning: supplying the --target x86_64-apple-macos14.0 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: directory not found for option &#x27;-L/nix/store/hcmmm9ia881f1a0gpdfcnc0z9r40sm88-llvm-18.1.8-lib/lib/clang/18/lib/darwin&#x27;
ld: unknown option: -flto=full
clang: error: linker command failed with exit code 1 (use -v to see invocation)
Error: /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/cc failed with status: 1
make: *** [Makefile:103: bin/sambamba-1.0.1] Error 1</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
