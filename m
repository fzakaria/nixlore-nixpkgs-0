From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat{,13,14,15,16}Packages: 25.0.0 -> 26.0.0, fix build
Date: Sat, 23 May 2026 16:22:33 +0000
Message-ID: <521558.c4525925290@nixpkgs.nixlore.dev>
In-Reply-To: <521558@nixpkgs.nixlore.dev>
References: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558#issuecomment-4525925290
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @NixOS/darwin-maintainers, hope you've had a wonderful day. I wanted to ping you because I've been trying to fix the gnat build issue on darwin, but haven't been able to solve it myself, and would like some outside help to see if there's anything I've missed.
>
> ## The Problem
> `gnat` currently fails to build on darwin on [hydra](https://hydra.nixos.org/build/326979137), or locally on machines that don't have the xcode command line tools installed. The reason for this is quite simple, the c/ada compiler used for these builds searches `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk` or `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk` for the macos sdk (`apple-sdk`) that it uses, where it finds libc and everything as I understand. The actual output of the command that fails (in hydra/local) is:
>
> ```
> ld: library not found for -lSystem
> collect2: error: ld returned 1 exit status
> ```
>
> Now, we need to use an externally built version of GCC to build gnat, as building ada support in gcc requires gcc built with ada support, thus we use the prebuilt binaries from the alire-project/GNAT-FSF-BUILDS project, packaged as `gnat-bootstrap` in nixpkgs. The reason they use the two above directories (I believe) is because their builds are configured with the following option:
>
> ```
> --with-specs='%{!sysroot=*:--sysroot=%:if-exists-else(/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk)}'
> ```
>
> I'm not quite sure why, but whenever this was tested locally on my machine, the following option was append to the gcc options list visible when `-v` is specified `--sysroot /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk`, even when I pass a different `--sysroot` myself (usually `pkgs.apple-sdk.sdkroot`, I think this is the proper option?).
>
> ## Fixes I've tried
> Adding extra c flags to the cc-wrapper setting `--sysroot` had no effect, as it was just overridden by the spec provided path later in the arguments. Neither was it possible to set the `--sysroot` for the linker, as it (`bintoolsDualAs`) doesn't support `--sysroot`.
>
> Adding `-I${apple-sdk.sdkroot}/lib` (or the same with `-B`) to the compiler flags fixed the immediate issue, but caused later builds to be unable to find basic headers like `stdio.h`:
>
> ```
> test.c:1:10: fatal error: stdio.h: No such file or directory
>     1 | #include <stdio.h>
>       |          ^~~~~~~~~
> compilation terminated.
> ```
>
> I honestly don't know what else to try. I'm not as experienced with c building on darwin, especially with gcc, so I'm not sure what else to do to allow the external gcc to find the nixpkgs provided apple-sdk instead of the out of sandbox one provided by the xcode command line tools. Sorry if this is long/just a ramble, but if anyone has more suggestions for me to try I'd love the input. Thank you for any help you can give, and I hope you have a wonderful day!
>
> ## Appendix
> The full configure options that the external gcc is built with are:
>
> ```
> ../src/configure --prefix=/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/aarch64-darwin/gcc/install --enable-languages=c,ada,c++ --enable-libstdcxx --enable-libstdcxx-threads --enable-libada --disable-nls --without-libiconv-prefix --disable-libstdcxx-pch --enable-lto --disable-multilib --disable-libcilkrts --with-build-sysroot=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk --with-specs='%{!sysroot=*:--sysroot=%:if-exists-else(/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk)}' --with-mpfr=/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/aarch64-darwin/mpfr/install --with-gmp=/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/aarch64-darwin/gmp/install --with-mpc=/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/aarch64-darwin/mpc/install --build=aarch64-apple-darwin23.6.0
> ```
Hi, you might want to check out my fix at #522847, which builds on master cc53fdd. It is currently stuck in the review process.
