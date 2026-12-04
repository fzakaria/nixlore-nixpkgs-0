From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/darwin: allow broader libLLVM names in bootstrap tools
Date: Fri, 04 Dec 2026 21:26:33 +0000
Message-ID: <597670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597670
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes a channel blocker for llvm 23 https://github.com/NixOS/nixpkgs/pull/562683, https://hydra.nixos.org/build/355941372

current llvm 21 installs like so:
```console
$ tree /nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/*.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM-21.1.8.dylib -> libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM-21.dylib -> libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLTO.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libRemarks.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/LLVMgold.dylib
```

whereas llvm 23 installs like so:
```console
$ tree /nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/*.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM-23.1.5.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM-23.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLTO.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libRemarks.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libRemarks.dylib -> libRemarks.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/LLVMgold.dylib
```

thus, in order for the necessary files to be included in the bootstrap tools, we expand from only copying libLLVM.dylib to libLLVM*.dylib, as is done for libclang-cpp*.dylib and libc++*.dylib already. this fixes `stdenvBootstrapTools.arm64-apple-darwin.test` on an llvm 23 stdenv.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin (`nix-build pkgs/top-level/release.nix -A stdenvBootstrapTools.arm64-apple-darwin.test`)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597670
base-commit: ad815f26fc2e49a4c6e70fd2dffeabd5a02ab1a0
