From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/pgbackrest: enable logging to file by default
Date: Wed, 26 Aug 2026 11:05:53 +0000
Message-ID: <556699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556699
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #556692 (this PR includes the commit)

Currently, _most_ of the pgbackrest log output is going to journald:

1. backup jobs, since each job is its own systemd unit
2. Synchronous archive-push, a child of the postgresql.service, logs to postgresql's journal.

There are two reasons why this PR enables logging to file by default in addition to the existing journal logs:

1. Commands such as a `restore` are usually executed manually. They will log their output to the operators shell whose history may be temporary. Since these are critical operations that are usually executed under pressure, it is nice to have their output permanently saved in a file just in case you ever have to retrace your steps.

2. The async archiver. It runs as a dedicated process under the postgres service. It does not log anything to the console/postgres-journal because the timing of its log messages would not match that of the other log messages in that journal (it is asynchronous). It would just be confusing. Therefore, the pgbackrest implementation silences console output for the async archiver [here](https://github.com/pgbackrest/pgbackrest/blob/908a11a841e85d4e66e4aa551380b52aabfe606f/src/command/archive/push/push.c#L350). For debugging the backup process, these logs are essential. The only way to get them is to have it log to a dedicated file.

This PR enables logging to file by default. The log files need to be accessible by the pgbackrest user as well as the postgresql user since its archive commands write logs as well.

Assisted-by: Claude Code (Claude Opus 5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556699
base-commit: fb6fd7a04abe09403de90bc7a0a24164775a8a59
