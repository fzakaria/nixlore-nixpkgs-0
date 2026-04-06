From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidndk-pkgs: add aarch64-darwin support
Date: Mon, 06 Apr 2026 15:25:16 +0000
Message-ID: <507296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507296
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Android NDK r23+ supports building on Apple Silicon using the
  universal darwin binary in the android ndk.
  The toolchain binaries are Mach-O format (not ELF), so we conditionally
  disable autoPatchelfHook on Darwin to avoid ELF parsing errors.

  This enables Android cross-compilation from Apple Silicon Macs.

  See: https://github.com/android/ndk/issues/1299

with these small changes, I was able to cross-compile from `aarch64-darwin` to relevant android targets (`aarch64-unknown-linux-android`, `armv7a-unknown-linux-androideabi`, `x86_64-unknown-linux-android`, `i686-unknown-linux-android`). W/O these changes, I would run into an error, `Android NDK doesn't support building on arm64-apple-darwin, as far as we know` which is incorrect according to the linked issue above.

I tested this by running the android build for xmtp lib targets on a M1 Mac in a oneliner

`nix build github:xmtp/libxmtp/push-rpwzltknwwwt#android-libs`
which will successfully cross-compile all the android library targets on mac silicon with these changes.

the android ndk uses a [Universal 2 binary](https://developer.apple.com/documentation/apple-silicon/building-a-universal-macos-binary) since the linked 1299 was merged, which supports apple silicon natively, so this is not using rosetta to cross-compile

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507296
base-commit: e1395f8edb311a5fb4114b4c1380530aa20fce10
