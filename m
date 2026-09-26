From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cuda: remove `cudatoolkit`
Date: Sat, 26 Sep 2026 21:45:31 +0000
Message-ID: <567250.c5850159636@nixpkgs.nixlore.dev>
In-Reply-To: <567250@nixpkgs.nixlore.dev>
References: <567250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567250#issuecomment-5850159636
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567250 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests`
Commit: `c40ec34e5a2815558883e6584cffc20c654efc9f`

---
### `x86_64-linux`

  ⏩ 11 packages marked as broken and skipped:

- haskellPackages.wigner-ville-accelerate
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.accelerate-blas
- haskellPackages.Obsidian
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-fourier-benchmark

  ❌ 7 packages failed to build:

- haskellPackages.nvvm
- haskellPackages.cufft
- haskellPackages.libnvvm
- haskellPackages.cublas
- haskellPackages.cusparse
- haskellPackages.cusolver
- haskellPackages.accelerate-llvm-ptx

  ✅ 1 package built:

- haskellPackages.cuda

---

Error logs: `x86_64-linux`

haskellPackages.nvvm
<pre>        Actual: String
    • In the expression: &quot;chs&quot;
      In the first argument of ‘(:)’, namely ‘(&quot;chs&quot;, pp_c2hs)’
      In the expression:
        (&quot;chs&quot;, pp_c2hs) : filter (\ x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                  ^^^^^

Setup.hs:109:75: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘&quot;chs&quot;’
      In the expression: fst x /= &quot;chs&quot;
      In the first argument of ‘filter’, namely ‘(\ x -&gt; fst x /= &quot;chs&quot;)’
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                                                           ^^^^^
</pre>

haskellPackages.cufft
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
215 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:222:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
222 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.libnvvm
<pre>/nix/store/c5j2gll8cck1apzcwmp9ysq56vqv218j-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/2rkcg9016kcgn95kw5w7kyzxjk8a35c2-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/c5j2gll8cck1apzcwmp9ysq56vqv218j-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/strip
Using tar found on system at:
/nix/store/41l3h8s1lr518n03bsrzv5vsf37bhnb9-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run configure with the verbosity flag -v3 to see the error messages.
</pre>

haskellPackages.cublas
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
189 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:196:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
196 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cusparse
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
185 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:192:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
192 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.accelerate-llvm-ptx
<pre>[29 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Execute.Async ( src/Data/Array/Accelerate/LLVM/PTX/Execute/Async.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Execute/Async.p_o )
[30 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Compile.Libdevice.Load ( src/Data/Array/Accelerate/LLVM/PTX/Compile/Libdevice/Load.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Compile/Libdevice/Load.p_o )
[31 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.State ( src/Data/Array/Accelerate/LLVM/PTX/State.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/State.p_o )
[32 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Array.Prim ( src/Data/Array/Accelerate/LLVM/PTX/Array/Prim.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Array/Prim.p_o )
[33 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Execute.Marshal ( src/Data/Array/Accelerate/LLVM/PTX/Execute/Marshal.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Execute/Marshal.p_o )
[34 of 44] Compiling GHC.Heap.NormalForm ( src/GHC/Heap/NormalForm.hs, dist/build/GHC/Heap/NormalForm.p_o )
[35 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Array.Data ( src/Data/Array/Accelerate/LLVM/PTX/Array/Data.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Array/Data.p_o )
[36 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Foreign ( src/Data/Array/Accelerate/LLVM/PTX/Foreign.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Foreign.p_o )
[37 of 44] Compiling Paths_accelerate_llvm_ptx ( dist/build/autogen/Paths_accelerate_llvm_ptx.hs, dist/build/Paths_accelerate_llvm_ptx.p_o )
[38 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Compile.Cache ( src/Data/Array/Accelerate/LLVM/PTX/Compile/Cache.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Compile/Cache.p_o )
[39 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Compile ( src/Data/Array/Accelerate/LLVM/PTX/Compile.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Compile.p_o )
[40 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Link ( src/Data/Array/Accelerate/LLVM/PTX/Link.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Link.p_o )
[41 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Execute ( src/Data/Array/Accelerate/LLVM/PTX/Execute.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Execute.p_o )
[42 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Embed ( src/Data/Array/Accelerate/LLVM/PTX/Embed.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Embed.p_o )
[43 of 44] Compiling Data.Array.Accelerate.LLVM.PTX ( src/Data/Array/Accelerate/LLVM/PTX.hs, dist/build/Data/Array/Accelerate/LLVM/PTX.p_o )
[44 of 44] Compiling System.Process.Extra ( src/System/Process/Extra.hs, dist/build/System/Process/Extra.p_o )
Preprocessing test suite &#x27;nofib-llvm-ptx&#x27; for accelerate-llvm-ptx-1.4.0.0...
Building test suite &#x27;nofib-llvm-ptx&#x27; for accelerate-llvm-ptx-1.4.0.0...
[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
/nix/store/dp0zdsysxsli2xncj4prvhsik08qn697-stdenv-linux/setup: line 1771:   461 Segmentation fault         (core dumped) ./Setup build $buildFlags</pre>
