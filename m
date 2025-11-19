From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Wed, 19 Nov 2025 04:54:40 +0000
Message-ID: <444056.c3550802782@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-3550802782
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to find some time to test this PR on my machine. Unfortunately, I'm not familiar enough with Julia to figure out what's causing the build to fail...

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444056`
Commit: `7fb53dba4a080d0951c5a6d6aaa9a7be7f5ac26c`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- julia (julia-stable, julia_112)
- julia_110
- julia_111

---

Error logs: `aarch64-darwin`

julia
<pre>WARNING: If you plan to use the dynamic library libopenblas64_p-r0.3.29.dylib, you must run:

&quot;make PREFIX=/your_installation_path/ install&quot;.

(or set PREFIX in Makefile.rule and run make install.

Note that any flags passed to make during build should also be passed to make install
to circumvent any install errors.

If you want to move the .dylib to a new location later, make sure you change
the internal name of the dylib with:

install_name_tool -id /new/absolute/path/to/libopenblas64_p-r0.3.29.dylib libopenblas64_p-r0.3.29.dylib

To install the library, you can run &quot;make PREFIX=/path/to/your/installation install&quot;.

Note that any flags passed to make during build should also be passed to make install
to circumvent any install errors.

make: *** [Makefile:86: julia-deps] Error 2</pre>

julia_110
<pre>[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceInstructionsMIR.cpp.o
1 warning generated.
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceInstructionFlagsMIR.cpp.o
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceIRReferences.cpp.o
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceVirtualRegisters.cpp.o
[ 98%] Linking CXX executable ../../bin/llvm-readobj
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceRegisterMasks.cpp.o
[ 98%] Built target llvm-readobj
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceRegisterDefs.cpp.o
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/ReduceRegisterUses.cpp.o
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/deltas/SimplifyInstructions.cpp.o
1 warning generated.
[ 98%] Linking CXX executable ../../bin/opt
[ 98%] Built target opt
[ 98%] Building CXX object tools/llvm-reduce/CMakeFiles/llvm-reduce.dir/llvm-reduce.cpp.o
[ 98%] Linking CXX executable ../../bin/llvm-reduce
[ 98%] Built target llvm-reduce
make[2]: *** [Makefile:156: all] Error 2
make[1]: *** [/nix/var/nix/builds/nix-2921-343605047/julia-1.10.10/deps/llvm.mk:267: scratch/llvm-julia-15.0.7-10/build_Release/build-compiled] Error 2
make: *** [Makefile:79: julia-deps] Error 2</pre>

julia_111
<pre>WARNING: If you plan to use the dynamic library libopenblas64__armv8p-r0.3.26.dylib, you must run:

&quot;make PREFIX=/your_installation_path/ install&quot;.

(or set PREFIX in Makefile.rule and run make install.

Note that any flags passed to make during build should also be passed to make install
to circumvent any install errors.

If you want to move the .dylib to a new location later, make sure you change
the internal name of the dylib with:

install_name_tool -id /new/absolute/path/to/libopenblas64__armv8p-r0.3.26.dylib libopenblas64__armv8p-r0.3.26.dylib

To install the library, you can run &quot;make PREFIX=/path/to/your/installation install&quot;.

Note that any flags passed to make during build should also be passed to make install
to circumvent any install errors.

make: *** [Makefile:79: julia-deps] Error 2</pre>

Full logs:
- [julia-aarch64-darwin.log](https://github.com/user-attachments/files/23619194/julia-aarch64-darwin.log)
- [julia_110-aarch64-darwin.log.zip](https://github.com/user-attachments/files/23619201/julia_110-aarch64-darwin.log.zip)
- [julia_111-aarch64-darwin.log](https://github.com/user-attachments/files/23619195/julia_111-aarch64-darwin.log)
