From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Fri, 04 Dec 2026 06:45:57 +0000
Message-ID: <597366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15417 was merged upstream a couple of weeks ago, Hadrian/GHC now supports cross-compiling a native compiler bindist ("stage3"). This seems like a very promising way to bootstrap GHC on targets without an existing bindist or Debian package.

In my case, I am most interested in `powerpc64le-linux-musl`. I had previously attempted a cross bootstrap using pre-Hadrian GHC versions (see https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3695118416 and following), but that required an unregisterised GHC step, which broke when NixOS upgraded to GCC 16. In contrast, this new stage3 bindist Just Works(tm) when copied to the destination machine and `./configure && make install`'d:
```
$ echo 'main = putStrLn "Hello World!"' > hello.hs
$ /tmp/ghc-native/bin/ghc hello.hs 
[1 of 2] Compiling Main             ( hello.hs, hello.o )
[2 of 2] Linking hello
$ ./hello 
Hello World!
$ file hello
hello: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/rxf60sq1vr6g12nssnnaa4nz23wwg7as-musl-1.2.6/lib/ld-musl-powerpc64le.so.1, not stripped
$ /tmp/ghc-native/bin/ghc-pkg recache && echo "ghc-pkg didn't crash!"
ghc-pkg didn't crash!
```
I'm not sure how best to package up the bindist (and unpackage it on the target machine), so this is just the first step: creating the `stage3` output containing the bindist files. Presumably this output would be passed to another derivation that nukes references and makes a tarball, a la `pkgs/stdenv/linux/make-bootstrap-tools-cross.nix`. With some guidance, I'm happy to implement that as well.

Note that while `stage3` is a native compiler, GHC is still configured with a cross `targetPlatform`, not `hostPlatform`, e.g. `pkgsCross.musl-power.buildPackages.haskell.compiler.ghcHEAD.override { enableStage3 = true; }`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597366
base-commit: 2c4aca94289fda784ae23345596e5c4e170f2723
