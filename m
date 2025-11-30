From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Sun, 30 Nov 2025 00:01:51 +0000
Message-ID: <466116.c3592038165@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-3592038165
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'll submit an LLVM issue.

I tried adding `-keep-llvm-files`, but that strangely causes a different error:

```
       > Command line: /nix/store/jxi4c45l3zxdhl4xsc00q92asz1nkl06-ghc-binary-9.8.4/bin/ghc -Wall -Wcompat -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage0/inplace/package.conf.d' '-this-unit-id os-string-2.0.7-f78c' '-this-package-name os-string' '-package-id base-4.19.2.0-9f38' '-package-id bytestring-0.12.2.0-232d' '-package-id deepseq-1.5.1.0-0e4a' '-package-id exceptions-0.10.9-3d9f' '-package-id template-haskell-2.22.0.0-594f' -i -i/build/ghc-9.10.3-source/_build/stage0/libraries/os-string/build -i/build/ghc-9.10.3-source/_build/stage0/libraries/os-string/build/autogen -i/build/ghc-9.10.3-source/libraries/os-string -I_build/stage0/libraries/os-string/build -I/build/ghc-9.10.3-source/libraries/bytestring/include -I/build/ghc-9.10.3-source/_build/stage0/libraries/bytestring/build/include -I/nix/store/jxi4c45l3zxdhl4xsc00q92asz1nkl06-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/base-4.19.2.0-9f38/include -I/nix/store/jxi4c45l3zxdhl4xsc00q92asz1nkl06-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/ghc-bignum-1.3-cecb/include -I/nix/store/jxi4c45l3zxdhl4xsc00q92asz1nkl06-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/rts-1.0.2/include -optP-include -optP_build/stage0/libraries/os-string/build/autogen/cabal_macros.h -outputdir _build/stage0/libraries/os-string/build -fdiagnostics-color=always -Wall -XHaskell2010 -optc-Wno-error=inline -c libraries/os-string/System/OsString/Internal/Exception.hs -o _build/stage0/libraries/os-string/build/System/OsString/Internal/Exception.o -O -H64m -O2 -fPIC -fexternal-dynamic-refs -keep-llvm-files -fno-warn-deprecated-flags
       > ===> Command failed with error code: 1
       > You are using an unsupported version of LLVM!
       > Currently only 11 up to 16 (non inclusive) is supported. System LLVM version: 20.1.8
       > We will try though...
       > opt: Unknown command line argument '-enable-new-pm=0'.  Try: 'opt --help'
       > opt: Did you mean '--enable-newgvn=0'?
       > `opt' failed in phase `LLVM Optimiser'. (Exit code: 1)
       > Command failed
       > Build failed.
```
