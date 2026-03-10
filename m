From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mautrix-signal: 26.02 -> 26.02.2
Date: Tue, 10 Mar 2026 22:48:23 +0000
Message-ID: <498655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498655
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #498596

Hey, I've tried upgrading mautrix-signal together with libsignal-ffi as usual, but libsignal-ffi doesn't build since 0.87.4.
```error: could not find native static library `crypto`, perhaps an -L flag is missing?```
I tried adding "-msse2" to [CFLAGs and CXXFLAGS](https://github.com/signalapp/libsignal/commit/38514bdc8acaaffbccd5c96515c68deb2019abe0#diff-48c0ee97c53013d18d6bbae44648f7fab9af2e0bf5b0dc1ca761e18ec5c478f2) or updating boringssl, but couldn't get it to work.
boringssl won't build since 0.20260204.0 even though I didn't notice something in the [BUILDING.md](https://boringssl.googlesource.com/boringssl/+/refs/tags/0.20260211.0/BUILDING.md) file.

I'd appreciate any help and will put this into draft for now.

Update: I can confirm that boring v5.0.2 is the issue, using the parent commit of https://github.com/signalapp/libsignal/commit/38514bdc8acaaffbccd5c96515c68deb2019abe0 works fine. So the issue should be here: https://github.com/signalapp/boring/commit/2c157897feea0c54f5eca93407a157fa90703b5f.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498655
base-commit: 4c7a21a55705b9d9e48ce13ccc3ce3b50456ff5c
