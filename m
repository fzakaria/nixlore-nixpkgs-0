From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib: limit attribute formatting in option errors
Date: Fri, 13 Nov 2026 06:56:59 +0000
Message-ID: <587538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587538
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #587286.

## Description

When an attribute set (in my case `pkgs.texlive`) is accidentally added to `environment.systemPackages`, NixOS evaluation can run out of memory while trying to display the invalid value in an error message.

`lib.options.showDefs` uses `lib.generators.toPretty` to format option definitions. `showDefs` limits the displayed output to exactly five lines and uses `withRecursion` to limit recursion depth but `toPretty` still formats every attribute before the result actually truncated.

The change here adds an `maxAttrs` (optional) argument to `toPretty` and is using `maxAttrs = 8` in `showDefs`. Additional attributes above the limit are represented by `...`, and the existing formatting behavior is what is was previously when no limit is specified.

Regression tests have been also added for attribute truncation, nested attribute sets, and avoiding evaluation of omitted attribute values.

### Implementation notes

The limit of eight attributes is intended to keep error messages useful enough without recursively formatting the entire attribute set. This limit is applied to each nested attribute set, not to list lengths or the evaluation cost of individual values.

### Testing

- `nix-instantiate --eval --strict lib/tests/misc.nix` - passed (`[ ]`).
- `bash lib/tests/modules.sh` - 414 passed, 0 failed.
- `git diff --check` - passed.
- Evaluated the original `config.system.path` reproducer with `environment.systemPackages = [ pkgs.texlive ];` using the patched checkout under a 512 MiB memory limit. It returned the expected package type error instead of being OOM-killed.
  - Peak resident memory: 247,064 KiB (~241 MiB).
  - Evaluation time: 1.37 seconds.
- The isolated `showDefs` reproducer also completed under a 512 MiB limit, using approximately 104 MiB of memory.

### AI assistance

ChatGPT (OpenAI GPT-6) was used to assist with investigating the OOM, developing the implementation and regression tests. The changes were manually reviewed and tested.

## Things done

- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.
- [x] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)].
  - [x] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and "core" functionality.
- [[Nixpkgs Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes)]
  - [ ] Package update: when the change is major or breaking.
- [[NixOS Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes)]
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587538
base-commit: 376fddd403b08ceb1398d4d71fd54baf314b1d87
