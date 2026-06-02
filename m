From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/seerr: add PostgreSQL database support
Date: Tue, 02 Jun 2026 14:33:53 +0000
Message-ID: <527158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527158
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`services.seerr` defaults to SQLite and previously exposed no typed database options, so PostgreSQL required hand-written systemd environment overrides.

Seerr supports PostgreSQL natively. This PR adds a `services.seerr.database` submodule, optional local PostgreSQL provisioning, secret-bearing `environmentFile` support, configuration assertions, and a PostgreSQL NixOS test while leaving SQLite as the compatible default.

The PostgreSQL test also exercises a service restart using the default local
database name.

Validation at the current head, [run 36113596225](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113596225)
(`nixpkgs-review pr 527158 --additional-package nixosTests.seerr`, `push-to-cache=true`,
`post-result=true`), reports `Commit: 745344928f7573bfedcb6e52921f3322b27a62b9` — exactly
the current head (an earlier revision of this description cited `d2d1a8113529`, which is
stale):

- `x86_64-linux`: `nixosTests.seerr` built, i.e. the Seerr NixOS VM test passed. No failures.
- `aarch64-linux`: `nixosTests.seerr` fails with `Required features: {kvm, nixos-test}` after
  `Failed to open the device 'kvm': Invalid argument` — the arm runner has no KVM; no aarch64
  VM-test pass is claimed.

The earlier [run 29595541406](https://github.com/caniko/nixpkgs-review-gha/actions/runs/29595541406)
was a plain `nixpkgs-review pr 527158` without `--additional-package`, so it built no NixOS
test; it is superseded by the run above.

The initial feature commit discloses assistance from Claude Opus 4.8, and the
final ownership-fix commit discloses assistance from OpenAI Codex (GPT-5).
The intervening `3e775e665582` commit has no `Assisted-by:` trailer; whether
LLM output was used in that commit has not been established.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was revised with AI assistance (tool: OpenCode, model: MiMo) as part of a template and evidence audit. Checklist items are checked only where a linked `nixpkgs-review-gha` report at the current head verifies them.

> **Additional disclosure (2026-09-27):** the commit-provenance note and checklist correction were prepared with AI assistance (OpenCode / GPT-6 Sol). The automation/AI checkbox is left unchecked pending confirmation of the intervening commit's provenance; a human-only commit would not require an `Assisted-by:` trailer.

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

> **TLC disclosure (2026-10-07):** these source/commit-count corrections were prepared with OpenCode / GPT-6.1 Sol (xhigh). The existing x86_64 VM report artifacts were independently downloaded and their SHA-256 digests verified against the artifact API; no new runtime-test claim is added.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527158
base-commit: eb003c651fe8f4a1168756909ebe0ba402200933
