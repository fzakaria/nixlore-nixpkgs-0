From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/forgejo: create the dump directory before the dump enters it
Date: Tue, 03 Nov 2026 09:21:06 +0000
Message-ID: <582601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582601
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.forgejo.dump.backupDir` only works while its directory exists, and on a filesystem of its own it never does: a `systemd.tmpfiles` rule declares the directory, a rule cannot be ordered after an arbitrary mount, so the rule runs before the mount, makes the directory on the root filesystem, and the mount then hides it. A dump that reaches a gigabyte is exactly the kind of file that gets a disk of its own, so this should work.

Two units then fail, each naming the same missing path:

- `forgejo.service` lists it in `ReadWritePaths=` and dies setting up its mount namespace: `Failed to set up mount namespacing: /dump/backup: No such file or directory`. Forgejo does not start at all.
- `forgejo-dump.service` sets `WorkingDirectory=` to it, and systemd changes into that directory before it runs any command of the unit, so an `ExecStartPre=` cannot create it: `Changing to the requested working directory failed`.

This change lets `forgejo.service` ignore the dump directory while it does not exist, gives `forgejo-dump.service` a `RequiresMountsFor=`, and has the dump create its directory as root — a mountpoint of its own belongs to root, so the unit's own user cannot create anything there — and enter it from a script instead of relying on `WorkingDirectory=`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixos/tests/forgejo.nix` gains a `dump-filesystem` specialisation whose `backupDir` sits on a `tmpfs`, and a subtest removes the directory, restarts `forgejo.service` and starts the dump. Written without the module change, the subtest fails at the restart with the mount namespace error above; with it, the archive is written and copied out of the VM as the existing backup subtest does:

    nix build .#nixosTests.forgejo.sqlite3

Only the `sqlite3` variant of the test matrix was run here; the dump path does not depend on the database.

Related: #322782 reports the same mount namespace error from a `ReadWritePaths=` entry that did not match the configured `dataDir`.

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

---

*Assisted-by: pi (deepseek-v4.1-flash), disclosed separately from the commit per the automation/AI policy. The build quoted above was run on my own machine and I have reviewed both the change and this summary.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582601
base-commit: c5169aa3126938452b9b48f707e3ea0176282f80
