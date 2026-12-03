From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Thu, 03 Dec 2026 09:45:56 +0000
Message-ID: <596902.c7374200336@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#issuecomment-7374200336
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin with [sigiro](https://sigiro.com) (akshatagarwl/sigiro#244), at 3e7d2de8207ce81cd6a6d4a8a410a4fd1860bb3e. `kani` builds from source in about 4 minutes, and `kani --version` passes. Run from a shell, `cargo kani` verifies our harnesses.

One problem on Darwin: inside a Nix build, `passthru.tests.proofs` fails:

```
$ nix build .#kani.tests.proofs
kani-test-proofs> execvp gcc failed: No such file or directory
kani-test-proofs> preprocessing has failed
kani-test-proofs> error: goto-cc exited with status exit status: 1
```

CBMC's `goto-cc` preprocesses Kani's C library with `gcc`. The wrapper adds `stdenv.cc` to `PATH`, and on Linux that provides `gcc`. On Darwin it is `clang-wrapper`, which has `cc` and `clang` but no `gcc`. From an interactive shell it works only because macOS ships `/usr/bin/gcc`. (This is with `sandbox = false`, so the build's `PATH` alone is enough to hide it.)

sigiro works around it by putting a `gcc` that runs `${stdenv.cc}/bin/cc` on `PATH`. A fix in the package could add the same shim to the wrapper's `PATH` on Darwin, or point CBMC's preprocessor at `cc` if it has an option for that.
