From: "VojtechStep" <VojtechStep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] raysession: 0.14.4 -> 0.18.0
Date: Sun, 15 Mar 2026 14:03:50 +0000
Message-ID: <500079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500079
X-GitHub-Login: VojtechStep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RaySession 0.17 switched from Qt5 to Qt6 and changed the underlying JACK python bindings from pyjacklib to jack-client, so I packaged that as well. I'd appreciate some feedback on the way I ended up handling the libpath.

I'm actively using this with pipewire-jack, so I guess this fixes #323195. ~~On the other hand 0.17 doesn't work for me with jackd; IIUC it's because jackd doesn't support the metadata API, which should be optional for raysession but is currently not handled properly. Upstream [patched this](https://github.com/Houston4444/RaySession/commit/c50b22eec800c2c70a0a13fe51d97407f5cf12e2) in an unreleased version, which I tried using~~
```nix
rev = "c50b22eec800c2c70a0a13fe51d97407f5cf12e2";
hash = "sha256-nvJIXW29AFNdf7/NWGr+YukJE2XU0pGh54dV/mLJcPc=";
```
~~and that worked with jackd for me.~~ Upstream released 0.18 with the fix.

I also fixed the bash completions for `ray_control`.

## Things done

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/500079
base-commit: c5aa7aeb94badb143de6d47415bd5ccb2e1b4e59
