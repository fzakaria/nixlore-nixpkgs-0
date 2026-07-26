From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 01:14:19 +0000
Message-ID: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What

- add `freenet-core` 0.2.106
- make its embedded build timestamp honor `SOURCE_DATE_EPOCH` instead of the build wall clock
- add LisaScheers as a package maintainer alongside Skye Soss
- add the `services.freenet-core` NixOS module, documentation, and VM test
- expose peer and gateway operation, P2P and API listeners, priority, environment, extra arguments, and optional firewall setup
- run the service as a dynamic user with systemd-managed private state/cache, journal logging, and a hardened sandbox
- disable the upstream self-updater so upgrades remain managed by Nix

The `-core` suffix distinguishes this Rust Freenet implementation from the existing `services.hyphanet` module for the Java project now known as Hyphanet. The HTTP/WebSocket API defaults to loopback, the P2P UDP listener uses upstream port 31337, and the firewall stays closed unless explicitly enabled. The module documentation explains UDP hole punching, symmetric-NAT/CGNAT limitations, and the extra upstream forwarding/public-reachability requirements for gateways.

The package commit is cherry-picked from #545671 with Skye Soss authorship preserved. That PR is now closed without merging; keeping the package here makes the module and VM test self-contained.

The matching nix-darwin module is [nix-darwin/nix-darwin#1840](https://github.com/nix-darwin/nix-darwin/pull/1840).

## Automation disclosure

This contribution was developed with assistance from an LLM (OpenAI Codex, GPT-5; GPT-6 for the September rebase and Hyphanet integration fix). The assisted commits include `Assisted-by:` trailers; the package commit from #545671 retains its original authorship and changes.

## Validation

September 26 rebase onto master:

- formatting checks, `git diff --check`, and `nixpkgs-vet` against master pass
- `freenet-core` evaluates on aarch64-darwin
- `nixosTests.freenet-core` evaluates on x86_64-linux and aarch64-linux
- the package, service implementation, and VM test are unchanged from the previously tested PR head; full package builds and VM execution were not repeated for this rebase

Earlier validation (before the September rebase):

- `nix fmt`, `git diff --check`, and `./ci/nixpkgs-vet.sh master`
- sandboxed `nix-build -A freenet-core --no-out-link --option sandbox true` on aarch64-darwin; `freenet --version` reports 0.2.106 and the deterministic `1980-01-01T00:00:00Z` timestamp
- a second sandboxed `--check` build reproduced the timestamp; the complete Darwin binary still differs because of separate embedded temporary Rust paths and Mach-O UUIDs
- `nix-build -A nixosTests.freenet-core --no-out-link` on aarch64-linux after rebasing onto current master; the VM verifies startup, the web interface, dynamic-user operation, JIT-compatible hardening, the syscall/address-family restrictions, managed state/cache directories, and journal logging
- `nix-build nixos/release.nix -A manualHTML --no-out-link`
- three successful `nixpkgs-review pr 545814` runs on x86_64-linux, aarch64-linux, and aarch64-darwin through the previous PR head; all GitHub PR checks pass on the rebased head

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545814
base-commit: de8e00bb4fe80fbaff013e23146aa5a97dacfc39
