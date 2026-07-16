From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sidplayfp: Fix linking on Darwin
Date: Thu, 16 Jul 2026 22:00:32 +0000
Message-ID: <542725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542725
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/337985363/log
```
Undefined symbols for architecture arm64:
  "_AudioComponentFindNext", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioComponentInstanceDispose", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioComponentInstanceNew", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioOutputUnitStart", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioOutputUnitStop", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitAddPropertyListener", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitGetProperty", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitGetPropertyInfo", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitInitialize", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitRender", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_AudioUnitSetProperty", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_CFRelease", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
  "_CFStringGetCString", referenced from:
      _ma_context_init__coreaudio in osaudio_miniaudio.o
```
## Things done

- Built on platform:
  - [x] x86_64-linux (no-op)
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542725
base-commit: b7be7c9f10ad47dcfef2e493a3a455aa45e0a6d5
