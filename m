From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc: relax native requirement with 'canExecute'
Date: Sun, 12 Apr 2026 20:42:17 +0000
Message-ID: <508737.c4232708161@nixpkgs.nixlore.dev>
In-Reply-To: <508737@nixpkgs.nixlore.dev>
References: <508737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508737#issuecomment-4232708161
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ uname -mo
Darwin arm64

$ nix-build -A pkgsStatic.ghc
/nix/store/6icddv2wpp131hsw18a10hrn9sydm796-ghc-native-bignum-static-arm64-apple-darwin-9.12.2

$ file result/lib/ghc-9.12.2/bin/ghc-9.12.2
result/lib/ghc-9.12.2/bin/ghc-9.12.2: Mach-O 64-bit executable arm64

$ ./result/bin/runghc hello.hs
"hello"

$ ./result/bin/ghc --make hello.hs
[1 of 2] Compiling Main             ( hello.hs, hello.o )
[2 of 2] Linking hello
ld: warning: directory not found for option '-L/nix/store/0d6zwrzpp3xfx2zbzxpgvc4jxpk82mdq-libiconv-static-arm64-apple-darwin-109.100.2/lib'
ld: warning: directory not found for option '-L/nix/store/57zdfv1z7r4d73aw70q5agpjg6wpkncx-clang-21.1.8-lib/arm64-apple-darwin/lib'
ld: library not found for -liconv
clang: error: linker command failed with exit code 1 (use -v to see invocation)
ghc-9.12.2: Uncaught exception ghc-9.12.2-a397:GHC.Utils.Panic.GhcException:

`arm64-apple-darwin-cc' failed in phase `Linker'. (Exit code: 1)

While handling `arm64-apple-darwin-cc' failed in phase `Linker'. (Exit code: 1)

HasCallStack backtrace:
  bracket, called at compiler/GHC/Driver/Make.hs:2959:3 in ghc-9.12.2-a397:GHC.Driver.Make

$ otool -L result/lib/ghc-9.12.2/bin/ghc-9.12.2
result/lib/ghc-9.12.2/bin/ghc-9.12.2:
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
```
