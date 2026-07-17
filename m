From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/sonarr: add local PostgreSQL provisioning
Date: Fri, 17 Jul 2026 13:26:45 +0000
Message-ID: <542948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542948
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an opt-in `services.sonarr.database.createLocally` mode that provisions the `sonarr-main` and `sonarr-log` PostgreSQL databases required by upstream. Sonarr connects over the Unix socket with peer authentication, so no database password is placed in the Nix store. SQLite remains the default.

The NixOS test verifies both database owners and schemas, absence of SQLite files, the web UI, and rechecks the PostgreSQL schemas after restart.

This is stacked on #542534, which introduces the private shared Servarr helper. The two Sonarr commits add provisioning and strengthen the restart assertions. The original Radarr feature commit is also included and will drop out once #542534 merges.

This change was implemented with assistance from OpenAI Codex (GPT-5). Maintainer review is requested under the nixpkgs automation/AI policy.

`nixpkgs-vet` passes at `ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26`.

Validation at the current head, [run 36113750498](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113750498)
(`nixpkgs-review pr 542948 --additional-package nixosTests.sonarr`, `push-to-cache=true`, `post-result=true`),
reports `Commit: ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26` — exactly the current head:

- `x86_64-linux`: `nixosTests.sonarr` built, i.e. the Sonarr NixOS VM test passed. No failures.
- `aarch64-linux`: `nixosTests.sonarr` fails to build with `Required features: {kvm, nixos-test}`
  after `Failed to open the device 'kvm': Invalid argument`. The arm runner has no KVM,
  so this is a CI-runner limitation rather than a defect in this PR; no aarch64 VM-test
  pass is claimed.

The earlier [run 29595541416](https://github.com/caniko/nixpkgs-review-gha/actions/runs/29595541416) was a
plain `nixpkgs-review pr 542948` without `--additional-package`, so it built no NixOS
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

> **TLC disclosure (2026-10-07):** these source/commit-count corrections were prepared with OpenCode / GPT-6.1 Sol (xhigh). The existing x86_64 VM report artifacts were independently downloaded and their SHA-256 digests verified against the artifact API; no new runtime-test claim is added.

> **Finalization disclosure (2026-10-08):** this review-status update was prepared with OpenCode / GPT-6.1 Sol (xhigh); it adds no new runtime-test or human-review claim.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542948
base-commit: 585e9d905fe3bf830ccca04bbbd0145d538aab93
