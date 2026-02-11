From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emscripten: 4.0.23 -> 5.0.0
Date: Wed, 11 Feb 2026 08:55:55 +0000
Message-ID: <489359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489359
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Bumped version, removed or adapted outdated patches.

I should note that *I am not quite sure this actually works*. Trying to compile a trivial hello world program produces this linker error:

```
error: undefined symbol: _emscripten_memcpy_js (referenced by root reference (e.g. compiled C/C++ code))
warning: To disable errors for undefined symbols use `-sERROR_ON_UNDEFINED_SYMBOLS=0`
warning: __emscripten_memcpy_js may need to be added to EXPORTED_FUNCTIONS if it arrives from a system library
Error: Aborting compilation due to previous errors
    at finalCombiner (file:///nix/store/m6krjlnbjh3afk3ygn2di5ck43l2dfyi-emscripten-5.0.0/share/emscripten/src/jsifier.mjs:926:13)
    at Module.runJSify (file:///nix/store/m6krjlnbjh3afk3ygn2di5ck43l2dfyi-emscripten-5.0.0/share/emscripten/src/jsifier.mjs:962:5)
    at file:///nix/store/m6krjlnbjh3afk3ygn2di5ck43l2dfyi-emscripten-5.0.0/share/emscripten/tools/compiler.mjs:108:17
emcc: error: '/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node /nix/store/m6krjlnbjh3afk3ygn2di5ck43l2dfyi-emscripten-5.0.0/share/emscripten/tools/compiler.mjs -' failed (returned 1)
```

My Emscripten enthusiasm exceeds my expertise, so maybe I am holding it wrong. I have seen similar errors with previous versions in Nixpkgs, although current `master` works. It would be appreciated if one of the maintainers (@qknight, @raitobezarius, @willcohen).

Also, the version number reported by `emcc` is wrong, because the version number in the Emscripten release tarball is wrong - I think they switched to 5.0.0 quite late in the process. We could patch that ourselves, of course.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489359
base-commit: 2b3fbf9d381d35fb054eab53652aa6fac9748e34
