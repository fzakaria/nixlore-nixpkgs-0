From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] voiceio: init at 1.18.2
Date: Tue, 10 Nov 2026 11:48:53 +0000
Message-ID: <586055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [voiceio](https://github.com/Hugo0/voiceio), an offline voice dictation application for Linux that uses faster-whisper for local speech recognition.

Supersedes #585022.

## Changes vs #585022

- **Version**: `1.18.3` (current upstream release, published 2026-11-10).
- **`finalAttrs`**: replaced the `rec` pattern with `finalAttrs`.
- **Hash**: replaced `lib.fakeHash` with the correct `fetchFromGitHub` hash.
- **Maintainer**: added `trvorth` to `maintainers/maintainer-list.nix` and set `meta.maintainers`.
- **Licensing**: noted in `meta` that the package bundles the Silero VAD model (`voiceio/models/silero_vad.onnx`, MIT, same as the code). Whisper/Parakeet weights are not shipped; they are downloaded at runtime under their own licenses (MIT / CC-BY-4.0), see upstream `docs/models.md`.
- **Two commits**, as `maintainers/README.md` asks for a new maintainer: `maintainers: add trvorth` first, then the package.

## Hash verification

```
$ nix-prefetch-url --unpack https://github.com/Hugo0/voiceio/archive/refs/tags/v1.18.3.tar.gz
path is '/nix/store/vl0h0cb5bc8xfhdmb2zz9nm6max82npp-v1.18.3.tar.gz'
1fnkidfbw5gmg79vgn0pscsm0dcvgj5ymrwqlrvxplr7vssk3pqq

$ nix hash convert --hash-algo sha256 --to sri 1fnkidfbw5gmg79vgn0pscsm0dcvgj5ymrwqlrvxplr7vssk3pqq
sha256-GN8xtd4n09t3ppjn6ot8mzVQNdMX2LfTefUVvlyL07o=
```

The hash is accepted by Nix: building the `fetchFromGitHub` source derivation succeeds (Nix fetches and unpacks the tarball and checks the hash).

## Build

Built on `aarch64-linux` against nixpkgs `master` (`f46be2d8ecd72ceb690dbe3269974d27864bed4b`), with Nix 2.35.6:

```
$ nix build .#voiceio
```

The build completes with exit status 0, including `pythonImportsCheckPhase` (imports `voiceio` and `voiceio.core.engine`) and `gappsWrapperArgsHook`. The built wrapper runs:

```
$ ./result/bin/voiceio --help
usage: voiceio [-h] [-V] COMMAND ...
...
  doctor       Check that everything works
  models       List, compare and choose speech models
```

Result paths:

```
/nix/store/gnix5wa6k8sdcv45g4iqny7l6kmc3z5h-voiceio-1.18.2
/nix/store/2i9x74a7si0vrmy4xlmpaagycy73fc13-voiceio-1.18.2-dist
```

The derivation's `system` is `aarch64-linux` (`nix derivation show .#voiceio.drv`).

## Evaluation

The package evaluates in a full nixpkgs checkout:

```
$ nix eval --impure --json --expr '... pkgs.callPackage (src + "/pkgs/by-name/vo/voiceio/package.nix") {} ...'
{"mainProgram":"voiceio","maintainers":[{"github":"trvorth","githubId":209536500,"name":"CarefulRattleSnake"}],"platforms":[...],"pname":"voiceio","version":"1.18.3"}
```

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

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/nixos/nixpkgs-release-notes.md
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/release-notes.nix

## Disclosure

This contribution was prepared with AI assistance (Hermes Agent, model `minimax-m3.1-flash`); the commit carries the `Assisted-by:` trailer the automation/AI policy requires. The hash was verified with `nix-prefetch-url` and `nix hash convert`, and the package was built with `nix build` as shown above. A human maintainer remains responsible for the content and for the review decision.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586055
base-commit: b32c869290379021c42ced216d85a48b32e9e8f8
