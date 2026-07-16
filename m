From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/radarr: add local PostgreSQL provisioning
Date: Thu, 16 Jul 2026 11:10:46 +0000
Message-ID: <542534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542534
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an opt-in `services.radarr.database.createLocally` mode that provisions the `radarr-main` and `radarr-log` PostgreSQL databases required by upstream. Radarr connects over the Unix socket with peer authentication, so no database password is placed in the Nix store. SQLite remains the default.

This also adds a private shared Servarr helper for subsequent Sonarr and Prowlarr follow-up PRs. The NixOS test verifies both database owners and schemas, absence of SQLite files, the web UI, and rechecks the PostgreSQL schemas after restart.

This change was implemented with assistance from OpenAI Codex (GPT-5). Maintainer review is requested under the nixpkgs automation/AI policy.

`nixpkgs-vet` passes at `dad8b4578b6d8cbd63757efd993402d71a93928c`.

Validation at the current head, [run 36113753417](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113753417)
(`nixpkgs-review pr 542534 --additional-package nixosTests.radarr`, `push-to-cache=true`, `post-result=true`),
reports `Commit: dad8b4578b6d8cbd63757efd993402d71a93928c` — exactly the current head:

- `x86_64-linux`: `nixosTests.radarr` built, i.e. the Radarr NixOS VM test passed. No failures.
- `aarch64-linux`: `nixosTests.radarr` fails to build with `Required features: {kvm, nixos-test}`
  after `Failed to open the device 'kvm': Invalid argument`. The arm runner has no KVM,
  so this is a CI-runner limitation rather than a defect in this PR; no aarch64 VM-test
  pass is claimed.

The earlier [run 29595541444](https://github.com/caniko/nixpkgs-review-gha/actions/runs/29595541444) was a
plain `nixpkgs-review pr 542534` without `--additional-package`, so it built no NixOS
test at all. It is superseded by the run above.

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
- [x] Follows the [automation/AI policy].

> **Disclosure:** this description was revised with AI assistance (tool: OpenCode, model: MiMo) as part of a template and evidence audit. Checklist items are checked only where a linked `nixpkgs-review-gha` report at the current head verifies them.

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

> **Finalization disclosure (2026-10-08):** this review-status update was prepared with OpenCode / GPT-6.1 Sol (xhigh); it adds no new runtime-test or human-review claim.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542534
base-commit: 0cbf34159c2fea4481b05a74218d55ac048a5ae8
