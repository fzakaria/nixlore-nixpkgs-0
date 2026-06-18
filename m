From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.80 -> 595.84
Date: Thu, 18 Jun 2026 17:35:16 +0000
Message-ID: <532767.c4744569380@nixpkgs.nixlore.dev>
In-Reply-To: <532767@nixpkgs.nixlore.dev>
References: <532767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532767#issuecomment-4744569380
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532767 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `d3c6f596423eaa6b57314fe30fed7c29c4ece799`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- bumblebee
- haskellPackages.Obsidian
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-blas
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.wigner-ville-accelerate
- primus

  :x: 13 packages failed to build:

- gl-gsync-demo
- goverlay
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.cublas
- haskellPackages.cufft
- haskellPackages.cusolver
- haskellPackages.cusparse
- haskellPackages.libnvvm
- haskellPackages.nvvm
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc

  :white_check_mark: 26 packages built:

- bottles
- bottles-unwrapped
- gwe
- haskellPackages.cuda
- libvibrant
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11, linuxKernel.packages.linux_6_12.nvidia_x11, linuxKernel.packages.linux_6_18.nvidia_x11, linuxKernel.packages.linux_6_6.nvidia_x11, linuxKernel.packages.linux_7_0.nvidia_x11, linuxKernel.packages.linux_7_1.nvidia_x11, linuxKernel.packages.linux_xanmod.nvidia_x11, linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxKernel.packages.linux_xanmod_stable.nvidia_x11, linuxKernel.packages.linux_zen.nvidia_x11)
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_6_18.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_7_0.nvidia_x11_production_open
- linuxKernel.packages.linux_7_1.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
- mangohud
- mangojuice
- nero-umu
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- vibrantlinux
- xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

gl-gsync-demo
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
gcc -Wall -O3 -std=c99   -c -o main.o main.c
gcc -Wall -O3 -std=c99   -c -o gsync.o gsync.c
gcc -Wall -O3 -std=c99   -c -o vsync.o vsync.c
gcc main.o gsync.o vsync.o -lXNVCtrl -lX11 -lXext -lGL -lGLU -lglut -lGLEW -lm -o gl-gsync-demo
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: vsync.o: in function `vsyncInitialize&#x27;:
vsync.c:(.text+0xf): undefined reference to `__glewXGetCurrentDisplay&#x27;
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: vsync.c:(.text+0x2b): undefined reference to `__GLXEW_EXT_swap_control&#x27;
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: vsync.o: in function `vsyncIsEnabled&#x27;:
vsync.c:(.text+0x70): undefined reference to `__glewXQueryDrawable&#x27;
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: vsync.o: in function `vsyncSetEnabled&#x27;:
vsync.c:(.text+0xc3): undefined reference to `__glewXSwapIntervalEXT&#x27;
collect2: error: ld returned 1 exit status
make: *** [Makefile:16: gl-gsync-demo] Error 1</pre>

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/gdvikgvw6pga6vy0bnpy38hyv1dvg3lb-lazarus-qt6-4.4-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/tmp.7ni0ymTZk0/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/tmp.7ni0ymTZk0/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097A874  WORK,  line 1378 of exttools.pas
  $00000000009789D8  EXECUTE,  line 947 of exttools.pas
  $0000000000513CFA  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C022  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

haskellPackages.accelerate-llvm-ptx
<pre>[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs:29:15: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:

*** Internal error in package accelerate ***
*** Please submit a bug report at https://github.com/AccelerateHS/accelerate/issues

CUDA Exception: no CUDA-capable device is detected
CallStack (from HasCallStack):
  internalError: Data.Array.Accelerate.LLVM.PTX.State:55:9

      Code: (GPU.runQ
               $ \ a -&gt; A.sum (A.map (+ 1) (a :: GPU.Acc (A.Vector Int))))
    • In the untyped splice:
        $(GPU.runQ
            $ \ a -&gt; A.sum (A.map (+ 1) (a :: A.Acc (A.Vector Int))))
   |
29 |       !prog = $(GPU.runQ $ \a -&gt; A.sum (A.map (+1) (a :: A.Acc (A.Vector Int))))
   |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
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

haskellPackages.libnvvm
<pre>/nix/store/k493jzz83044mqayvlb6247l35780kxy-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/hvlf3xzdw0p5s3kybdkch6iqyz0740rc-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/k493jzz83044mqayvlb6247l35780kxy-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run configure with the verbosity flag -v3 to see the error messages.
</pre>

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

tuxclocker-nvidia-plugin
<pre>  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                          ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:156:69: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 2)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                                                  ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getCoreClockWrite(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:231:41: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                          ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:231:61: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                                              ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getVoltageOffset(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:780:45: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                          ~~~~~~~~~~~~~~~~~~~^~~~~~
../src/plugins/Nvidia.cpp:780:72: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                                                     ~~~~~~~~~~~~~~~~~~~^~~~~~
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
