From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: 3.7.1 -> 3.8.0; python3Packages.torch: 2.13.0 -> 2.14.1
Date: Mon, 12 Oct 2026 06:23:15 +0000
Message-ID: <559522.c6118928625@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522#issuecomment-6118928625
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`triton-llvm` from this PR fails to build for me on aarch64-linux (Nixpkgs master `86c5d7a4` with the triton-llvm and triton commits of this PR applied; GCC 16.2.0, binutils 2.46). The final link of the multicall `bin/llvm` fails:

```
FAILED: [code=1] bin/llvm
ld.bfd: tools/llvm-debuginfod/CMakeFiles/obj.llvm-debuginfod.dir/llvm-debuginfod.cpp.o: undefined reference to symbol '_ZN4llvm10HTTPServer6listenEv'
ld.bfd: /build/source/llvm/build/./lib/libLLVMHTTP.so.23.0git: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
```

The new source (`triton-lang/llvm-project@5f07f818`) includes llvm/llvm-project#191202, which moved the HTTP client/server out of `LLVMDebuginfod` into a separate `LLVMHTTP` library. That change added `LLVMHTTP` next to `LLVMDebuginfod` for every tool that links it (`llvm-debuginfod`, `llvm-objdump`, `llvm-symbolizer`, `llvm-cov`, …), but those `target_link_libraries` calls are skipped under `LLVM_TOOL_LLVM_DRIVER_BUILD`, and `llvm/tools/llvm-driver/CMakeLists.txt` still only has:

```cmake
target_link_libraries(llvm-driver PUBLIC LLVMDebuginfod)
```

`LLVMDebuginfod` links `LLVMHTTP` privately, so with `BUILD_SHARED_LIBS` and `ld.bfd`'s default `--no-copy-dt-needed-entries`, the driver can't resolve `llvm-debuginfod.cpp`'s direct `HTTPServer` calls. The previous source (`llvm/llvm-project@1f126a6d`) predates the split, which is why the current `triton-llvm` builds (it's cached for aarch64-linux). Upstream `main` still has the same `llvm-driver` link line, so this isn't specific to the Triton fork.

Adding `LLVMHTTP` to the driver's link line fixes it for me:

```nix
postPatch = ''
  # ...
  substituteInPlace llvm/tools/llvm-driver/CMakeLists.txt \
    --replace-fail \
      "target_link_libraries(llvm-driver PUBLIC LLVMDebuginfod)" \
      "target_link_libraries(llvm-driver PUBLIC LLVMDebuginfod LLVMHTTP)"
'';
```

With that, `bin/llvm` links (`[8945/8988] Linking CXX executable bin/llvm`) and the build continues; the rest of the `triton-llvm` build is still running here and I'll follow up if anything else breaks. (Alternatively, `LLVM_TOOL_LLVM_DRIVER_BUILD = false` would sidestep it at the cost of the space savings.)

_This comment was drafted with Claude Code (Claude Opus 5.5) from my build logs._
