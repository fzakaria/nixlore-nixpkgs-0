From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc: relax native requirement with 'canExecute'
Date: Sun, 12 Apr 2026 20:39:29 +0000
Message-ID: <508737.c4232703721@nixpkgs.nixlore.dev>
In-Reply-To: <508737@nixpkgs.nixlore.dev>
References: <508737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508737#issuecomment-4232703721
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ uname -mo
x86_64 GNU/Linux

$ nix-build -A pkgsStatic.ghc
/nix/store/cp70k4dswxz4r8jcyr1sy9bi3v8yp63m-ghc-musl-native-bignum-static-x86_64-unknown-linux-musl-9.12.2

$ file result/lib/ghc-9.12.2/bin/ghc-9.12.2
result/lib/ghc-9.12.2/bin/ghc-9.12.2: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped

$ ./result/bin/runghc hello.hs
"hello"

$ ./result/bin/ghc --make hello.hs
[1 of 2] Compiling Main             ( hello.hs, hello.o )
[2 of 2] Linking hello

$ ldd result/lib/ghc-9.12.2/bin/ghc-9.12.2
	not a dynamic executable

$ file hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/81a2xfzgs624p618cnna520yvjflz4fp-musl-static-x86_64-unknown-linux-musl-1.2.5/lib/ld-musl-x86_64.so.1, not stripped

$ ./hello     
"hello"
```
