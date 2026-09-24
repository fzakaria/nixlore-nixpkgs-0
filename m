From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtksourceview4: prevent Xvfb reset during tests
Date: Thu, 24 Sep 2026 20:21:32 +0000
Message-ID: <566623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566623
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTKSourceView 4 sometimes loses its test display between tests. One [CI run](https://github.com/nix-forge/nix-conf/actions/runs/34178900218/job/101913738659) failed because a test could not open the display. A retry can pass, which makes the failure hard to catch and wastes build time.

This change keeps the test display running until all 23 tests finish. In a separate check with 1,000 short connections, the original setup lost the display five times and the changed setup lost it zero times. The [next CI run](https://github.com/nix-forge/nix-conf/actions/runs/34184254470/job/101929307917) passed all 23 tests. The failure is intermittent, so one passing run alone does not prove it is gone.

I built GTKSourceView 4 and its package test on Linux with `nixpkgs-review`. All 23 package tests passed. `nixfmt --check` and `git diff --check` passed.

OpenAI Codex (GPT-6) helped investigate, test, and write this PR. The contributor reviewed the change and description.

## Evidence

The [failing CI run](https://github.com/nix-forge/nix-conf/actions/runs/34178900218/job/101913738659) recorded 22 of 23 passing tests and `test-search-context` failing to open its display. A separate 1,000 connection probe recorded five failures with the default X server and zero with `-noreset`. The [patched CI run](https://github.com/nix-forge/nix-conf/actions/runs/34184254470/job/101929307917) passed 23 of 23. Unpatched reruns also pass, so the evidence supports an intermittent display reset problem. The PR only changes GTKSourceView 4.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566623
base-commit: 7100ce2481705a649ba4b8f34ba49aafbee94044
