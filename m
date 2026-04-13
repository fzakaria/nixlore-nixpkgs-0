From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] open-webui: Add missing datasets dependency for local "transformers" text-to-speech (TTS)
Date: Mon, 13 Apr 2026 19:59:03 +0000
Message-ID: <509699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Readded an older Python package datasets version from https://github.com/NixOS/nixpkgs/commit/e80cc8d10b4ebb89f83d0943c754bd662f701de2 to download speech models ( SpeechT5 speaker embedding dataset Matthijs/cmu-arctic-xvectors) from Huggingface in open-webui. Otherwise
we get the following runtime error:
```
File "/nix/store/la8ip2dp3y02kx768rm9x8xbd93d4wrq-open-webui-0.8.12/lib/python3.13/site-packages/open_webui/routers/audio.py", line 530, in speech
open-webui[582836]:     load_speech_pipeline(request)
open-webui[582836]:     ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
open-webui[582836]:   File "/nix/store/la8ip2dp3y02kx768rm9x8xbd93d4wrq-open-webui-0.8.12/lib/python3.13/site-packages/open_webui/routers/audio.py", line 306, in load_speech_pipeline
open-webui[582836]:     from datasets import load_dataset
open-webui[582836]: ModuleNotFoundError: No module named 'datasets'
```
It needs to be an older <4 version, otherwise we get `RuntimeError: Dataset scripts are no longer supported, but found cmu-arctic-xvectors.py`. See https://github.com/open-webui/open-webui/pull/22365

relates to #361550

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509699
base-commit: 634b250b97e6cc760363246bdcaed83ffaf595d1
