From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Sun, 21 Dec 2025 16:59:16 +0000
Message-ID: <472361.c3679092938@nixpkgs.nixlore.dev>
In-Reply-To: <472361@nixpkgs.nixlore.dev>
References: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361#issuecomment-3679092938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: unfortunately the regular, non-static build fails :D. Not sure whether that was the case before already or not.

Seems like that fails before my changes already with:

```
Running phase: buildPhase
Preprocessing executable 'hello' for hello-1.0.0.2...
Building executable 'hello' for hello-1.0.0.2...
[1 of 1] Compiling Main             ( src/hello.hs, dist/build/hello/hello-tmp/Main.o )
[2 of 2] Linking dist/build/hello/hello
x86_64-unknown-freebsd-ld: error: undefined symbol: pthread_condattr_init
>>> referenced by OSThreads.c
>>>               OSThreads.o:(initCondition) in archive /nix/store/qn1k3hblb6rzzd7dyc86xdd3iy2nrjjj-x86_64-unknown-freebsd-ghc-native-bignum-9.10.3/lib/x86_64-unknown-freebsd-ghc-9.10.3/lib/../lib/x86_64-freebsd-ghc-9.10.3/rts-1.0.2/libHSrts-1.0.2.a

x86_64-unknown-freebsd-ld: error: undefined symbol: pthread_condattr_destroy
>>> referenced by OSThreads.c
>>>               OSThreads.o:(initCondition) in archive /nix/store/qn1k3hblb6rzzd7dyc86xdd3iy2nrjjj-x86_64-unknown-freebsd-ghc-native-bignum-9.10.3/lib/x86_64-unknown-freebsd-ghc-9.10.3/lib/../lib/x86_64-freebsd-ghc-9.10.3/rts-1.0.2/libHSrts-1.0.2.a

x86_64-unknown-freebsd-ld: error: undefined symbol: pthread_create
>>> referenced by OSThreads.c
>>>               OSThreads.o:(createAttachedOSThread) in archive /nix/store/qn1k3hblb6rzzd7dyc86xdd3iy2nrjjj-x86_64-unknown-freebsd-ghc-native-bignum-9.10.3/lib/x86_64-unknown-freebsd-ghc-9.10.3/lib/../lib/x86_64-freebsd-ghc-9.10.3/rts-1.0.2/libHSrts-1.0.2.a
clang: error: linker command failed with exit code 1 (use -v to see invocation)
x86_64-unknown-freebsd-ghc-9.10.3: `x86_64-unknown-freebsd-cc' failed in phase `Linker'. (Exit code: 1)
```

That's `pkgsCross.x86_64-freebsd.haskell.packages.native-bignum.ghc910.hello` and running it on aarch64-linux, didn't test anything else.
