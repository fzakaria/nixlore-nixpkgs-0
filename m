From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: fix aarch64-linux build
Date: Tue, 04 Nov 2025 20:01:09 +0000
Message-ID: <458575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458575
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for change: immich recently added OCR support (via https://github.com/NixOS/nixpkgs/pull/457059), depending on rapidocr, which has been [marked as "bad" on aarch64-linux](https://github.com/pluiedev/nixpkgs/blob/0951d8faa324c89ff2e206c21d44d6218472b38c/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix#L123-L125) since it was added to nixpkgs. When building with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`, it currently throws:
```
       > Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
       > Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
       > Error in cpuinfo: failed to parse both lists of possible and present processors
       > terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
       >   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
       >
       > /nix/store/j31jxdli48d90d96iwq40fb1bbwfq9z5-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   272 Aborted                    (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
       For full logs, run:
         nix log /nix/store/a3ma9547bqkk895qqm1r5aj8m6pabcgq-python3.13-rapidocr-onnxruntime-1.4.4.drv
```
 (Unsure why [hydra immich aarch64-linux builds](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.immich.aarch64-linux) are passing though. @dotlambda?).

This backports some fixes from https://github.com/microsoft/onnxruntime/pull/25228, which _should_ get pulled in by https://github.com/NixOS/nixpkgs/pull/450587, but that's currently broken by another issue.

[Built](https://github.com/tlvince/nixos-config/pull/371#issuecomment-3487509746) and tested (in immich):
```
cm3588 machine-learning[252983]: [INFO] 2025-11-04 19:52:42,606 [RapidOCR] base.py:22: Using engine_name: onnxruntime
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458575
base-commit: afa6d065ea11f4103f707993c43a796f3e269f32
