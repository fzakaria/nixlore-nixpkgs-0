From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 20:39:50 +0000
Message-ID: <460725.c3523832566@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523832566
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I updated my config to drop the trailing`.0` from the nixpkgs channel, eradicated all mention of overlays from my flake (they were all empty arrays), and published my latest `flake.lock`. Re-ran `nix flake update --flake ~/.local/share/fleek/ && sudo nix run nix-darwin -- switch --flake ~/.local/share/fleek` and I'm still getting build errors:
```console
error: builder for '/nix/store/382mmwd0lky8dy9phja6qlm9537biyc5-llvm-21.1.2.drv' failed with exit code 2;
       last 25 log lines:
       > [4802/4803] Linking CXX executable unittests/tools/llvm-mca/LLVMMCATests
       > [4803/4803] Linking CXX executable unittests/tools/llvm-exegesis/LLVMExegesisTests
       > buildPhase completed in 27 minutes 29 seconds
       > Running phase: checkPhase
       > check flags: -j10 check-all
       > [1/2] Preparing lit tests
       > [1/2] Running all regression tests
       > llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using split-file: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/split-file
       > llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using yaml2obj: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/yaml2obj
       > llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using llvm-objcopy: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/llvm-objcopy
       > llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/TestingConfig.py:157: fatal: unable to parse config file '/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py', traceback: Traceback (most recent call last):
       >   File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/TestingConfig.py", line 145, in load_from_path
       >     exec(compile(data, path, "exec"), cfg_globals, None)
       >     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py", line 642, in <module>
       >     if host_unwind_supports_jit():
       >        ~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py", line 618, in host_unwind_supports_jit
       >     "arm64" in config.host_triple
       >     or "x86_64" in config.host_triple
       > AssertionError
       >
       > FAILED: [code=2] CMakeFiles/check-all /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/CMakeFiles/check-all
       > cd /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build && /nix/store/sxghb9jr66b2319nn7b2prr4psxq36x1-python3-3.13.8-env/bin/python3.13 /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/./bin/llvm-lit --verbose -j10 --param polly_site_config=/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test/Unit/lit.site.cfg /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/utils/mlgo-utils /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/utils/lit /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/test
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/382mmwd0lky8dy9phja6qlm9537biyc5-llvm-21.1.2.drv'.
error: 1 dependencies of derivation '/nix/store/gr1wfmsic8189jwh4dp4z7qvgyiw4jf2-apple-sdk-11.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/683vbvq8921zzk3y0p2c8i3mryfqhn0q-cctools-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/668wbrg6jmhs1mjagw2l9p5f2b4n3482-cctools-binutils-darwin-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxyx61bxagad9m2m46pnyfra6kndmfk8-clang-21.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/06zc2fgqqdbcf2lqpsf1z85wqqncav6b-python3-3.13.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21dmyf3wwzpi02lcd7c0qcsxvpwi7gqv-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h77i96459z28a1r65srisrz2i8s70mza-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wr9250sx7gk7mkvbw2dkliky59q2fd47-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sc90r4ixjngghla7w0w7qhsrfa3pkf2r-darwin-system-25.11.5125a3c.drv' failed to build
```
