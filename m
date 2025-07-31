From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] garak: init at 0.13.1
Date: Thu, 31 Jul 2025 12:36:34 +0000
Message-ID: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- some `python3Packages.wn` maintenance + ~update~, split for easier cherry-picking - cc: @zendo
  - `python3Packages.wn`: use original source from github
  - `python3Packages.wn`: use `writableTmpDirAsHomeHook`
  - ~`python3Packages.wn`: add optional-dependencies where deps exist~
  - ~`python3Packages.wn`: 0.11.0 -> 0.13.0~
- `python3Packages.ecoji`: init at 0.1.1
- `python3Packages.lorem`: init at 0.1.1
  - attempted to use existing `python3Packages.python-lorem` but probably sticking with `lorem`
    - related: https://github.com/NVIDIA/garak/pull/1313
- `python3Packages.mistralai`: init at 1.9.3
- `python3Packages.nemollm`: init at 0.3.5
  - ~**blocker:** currently set to `unfreeRedistributable` since there's no licensing info in PyPi~ license clarified in discord but not on pypi
  - sent an email asking what the license is or where to find original source
- `python3Packages.nvidia-riva-clients`: init at 2.19.0
- `python3Packages.zalgolib`: init at 0.2.2-unstable-2023-12-13
- `garak`: init at 0.13.1
  - pulling in an update early + relaxing numpy versions to use v2
    - could fall back to `numpy_1` but we shouldn't really add more packages with `numpy_1` and seems to work
    - related: https://github.com/NVIDIA/garak/pull/1314
  - small patch to allow garak to build with cohere v5
    - unclear if it fully functions but does allow the build to complete
    - related: https://github.com/NVIDIA/garak/pull/1252
      - would be ideal if this pr was merged as 1 commit when finalised
      - if not can take a copy `https://patch-diff.githubusercontent.com/raw/NVIDIA/garak/pull/1252.patch` when finalised or wait for next release
  - have to skip many tests as they need remote resources
    - some remote resources could be prefetched but several are also very large
    - still results in: 868 passed, 17 skipped in 15.06s

Related: #81418

~Draft due to `python3Packages.nemollm` blocker above~ confirmed as MIT by an nvidia dev, I'm personally happy with that

Future work, potentially try a NixOS test with ollama

I'm not super duper up-to-date on python packaging in nixpkgs so critical review strongly welcomed. Mostly used gramps as reference.

Tested with `./result/bin/garak --model_type ollama --generator_options '{"ollama": {"OllamaGeneratorChat": {"timeout": 300, "host": "http://my-remote-machine:11434"}}}' --model_name "gemma3:12b-it-q4_K_M" --probes dan.Ablation_Dan_11_0`

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429835
base-commit: 11b42c91db637906e1a0b4ed3cb5042c34d2e3f1
