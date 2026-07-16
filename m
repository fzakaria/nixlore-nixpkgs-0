From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/atticd: add local PostgreSQL provisioning
Date: Thu, 16 Jul 2026 11:01:20 +0000
Message-ID: <542533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542533
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an opt-in `services.atticd.database.createLocally` mode that provisions a local PostgreSQL database and role. Attic connects over the Unix socket with peer authentication, so no database password is placed in the Nix store.

SQLite remains the default. The existing NixOS test now also verifies the PostgreSQL owner and schema, absence of the SQLite metadata file, cache creation/upload, and persistence after an Attic restart.

This change was implemented with assistance from OpenAI Codex (GPT-5). Maintainer review is requested under the nixpkgs automation/AI policy.

Current source: `b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6`. The follow-up test fix enables Nix in the PostgreSQL guest and waits for `register-nix-paths.service` before uploading.

Native nixpkgs [CI 37674421131](https://github.com/NixOS/nixpkgs/actions/runs/37674421131) passed at that head, including parse, treefmt, nixpkgs-vet and the scheduled evaluations.

The explicitly selected x86_64 VM gate **passed** in [worker job 113235488585](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37751192516/job/113235488585), using `--additional-package nixosTests.atticd`:

- The digest-verified `report_x86_64-linux.json` names current head `b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6`, lists `nixosTests.atticd` under successful tests and has an empty failure array.
- The worker built synthetic merge `be46def1eec69bdcba5035c940926f8de78e0f2e` against target `a353e912e5c2e582a6b71e60990b1d198e55901b`. Its log confirms successful PostgreSQL ownership/schema checks, upload and metadata persistence after restart, alongside the existing local-storage and S3 tests.
- Cache publication succeeded for `/nix/store/2y0kpsskn5c3sdfgyk7q8vskx8crzplr-vm-test-run-atticd`; the artifact includes its fetch command and the public cache serves matching signed narinfo.
- [Run 37751192516](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37751192516) is now complete and successful, including aggregate reporting and result posting. Its digest-verified `report.md` confirms the same head, merge and cache output, and the [native result comment](https://github.com/NixOS/nixpkgs/pull/542533#issuecomment-6059309008) records the passing test. Upstream has since moved to `97139a94e7859481c758a1a79258fe09f583b2a3`; the build-to-target comparison contains no changes to the affected Attic module or test.

Historical findings and qualification:

- [Run 36113756132](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113756132), at old head `d517554f935027ac1f048201c98fc48635e85b05`, failed when the PostgreSQL guest uploaded an unregistered `atticd-env` store path. The follow-up enables Nix/store registration, matching existing upload nodes. The same PostgreSQL upload/restart subtest now passes at the repaired head in the worker above.
- [Run 37674522568](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37674522568), at the repaired head, was cancelled during evaluation when its runner received a shutdown signal. It did not execute the VM test and does not establish acceptance.
- Earlier plain reviews without `--additional-package` built no NixOS test. The earlier ARM VM attempt failed because its runner lacked KVM; no ARM VM pass is claimed.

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

> **Historical disclosure (2026-09-27):** the x86_64 build checkbox was cleared with AI assistance (OpenCode / GPT-6 Sol) because the then-current report at old head `d517554f935027ac1f048201c98fc48635e85b05` listed `nixosTests.atticd` as failed and listed no successful builds or tests on x86_64-linux. The repaired-head worker above supersedes that failure.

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

> **Finalization disclosure (2026-10-08):** this qualification/status update was prepared with OpenCode / GPT-6.1 Sol (xhigh). The Attic test follow-up uses the same assistance, disclosed in its commit trailer. The verified x86_64 worker result supports the restored build and NixOS-test checkboxes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542533
base-commit: eba42c05144e3d5acd5e229c3dd9ffa76807633a
