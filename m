From: "LCS-Dev-Ergos" <LCS-Dev-Ergos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cbqn: 0.11.0 -> 0.12.0
Date: Fri, 25 Sep 2026 21:14:09 +0000
Message-ID: <566959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566959
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps CBQN from 0.11.0 to 0.12.0, which came out at the end of June and hadn't made it into nixpkgs yet.

Since `sources.nix` pins CBQN together with its build-time submodules, I checked what the `v0.12.0` tag points to. Singeli moved to `5187ed3`, so I bumped it alongside; the bytecode and replxx submodules are still on the commits we already fetch, so those are untouched.

There's no changelog file upstream, but here's the compare view: https://github.com/dzaima/CBQN/compare/v0.11.0...v0.12.0. The changes that stood out to me:

- "proper fills" are now on by default, together with a long series of fill fixes;
- the FFI was rewritten, with a new `•foreign` namespace and `↑‿path •FFI …` to resolve a library automatically;
- the usual round of performance work and bug fixes, including a use-after-free and a few UB fixes.

The fills change could in principle surprise code that relied on the old behaviour, but it's a language-level fix rather than a packaging concern, and the full test suite in `installCheckPhase` (the mlochbaum/BQN tests plus CBQN's own) passes.

I could only build this on aarch64-darwin, so I'd appreciate it if someone kept an eye on the Linux builds in CI.

I used Claude Code (Claude Opus 5.5) to help prepare this update; I reviewed the diff, the builds and the test results myself before opening it.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`nixpkgs-review wip` on aarch64-darwin
4 packages built: `cbqn`, `cbqn-replxx`, `cbqn-standalone`, `cbqn-standalone-replxx`. Each one reports `CBQN 0.12.0` and evaluates `+´ 1+↕10` to `55`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566959
base-commit: 8462f03cf6f6a51615428a474f83e9c14c154a5a
