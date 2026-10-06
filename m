From: "chemonke" <chemonke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.qiskit*: unbreak, update, add maintainer
Date: Tue, 06 Oct 2026 23:23:43 +0000
Message-ID: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am willing to maintain the orphaned qiskit packages in nixpkgs. I've only used qiskit for a couple of weeks in 2024 so I am by no means an expert, but I think they are important to have in nixpkgs.

### Global changes
- replaced `rec` with `finalAttrs`
- added myself as maintainer

### `python-constraint`
- changed `pname` to fix a metadata error https://hydra.nixos.org/build/347402446

### `qiskit`
- version update
- added `passthru.tests` to avoid infinite recursion with `qiskit-aer`.
- 65/~65k tests fail. They are from deprecation warnings in mpmath and circuit diagram generation mismatches that are just barely above the test threshold (5.1%, limit = 5.0%). Neither should affect how the package works for users.

### `qiskit-aer`
- enabled tests
- added patches for tests

### `qiskit-algorithms`
- new package, needed to unbreak `qiskit-{nature,optimization,finance}`

### `qiskit-nature`
- version update
- enable tests
- unbreak

### `qiskit-optimization`
- unbreak

### `qiskit-finance`
- added patch for failing tests
- unbreak

### `qiskit-machine-learning`
- Will get its own PR because it requires multiple new package additions

### Questions
1. The [nixpkgs reference manual](https://nixos.org/manual/nixpkgs/unstable/#how-to-solve-circular-dependencies) describes solving infinite recursions with `overridePythonAttrs`, but the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs) ask contributors not to use it. I opted for `passthru.test` with a separate tests.nix because I found other people solving infinite recursions like that, but I find the documentation a bit confusing.
2. I know we shouldn't burden hydra with long package tests, but what qualifies as "long"? I timed a nixpkgs-review and it doesn't seem excessive to me.
`nix run nixpkgs#nixpkgs-review rev HEAD  438.25s user 43.89s system 385% cpu 2:05.05 total`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

LLM disclosure: The only LLM use was for finding the patches of unmerged PRs that fix failling tests (qiskit-finance, qiskit-algorithms), which I have reviewed. The rest is my own work.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571099
base-commit: 9c5a2cb9fe546df4d3c47a82cb90f3304dd5a1bb
