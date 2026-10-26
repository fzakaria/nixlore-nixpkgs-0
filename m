From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/immich: don't make machine-learning require postgresql
Date: Mon, 26 Oct 2026 05:22:26 +0000
Message-ID: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`immich-machine-learning` is a stateless inference HTTP server and never connects to the database, but the module makes it `Requires=`/`After=` `postgresql.target`.

With `Requires=`, any PostgreSQL stop (maintenance, a major-version upgrade, a writer fence) also stops machine-learning. It exits cleanly, so `Restart=on-failure` doesn't bring it back when PostgreSQL returns, and only `immich-server` gets restarted through its own dependency. Smart search then fails with `Machine learning request ... failed for all URLs` / `ECONNREFUSED :3003` until someone restarts the service by hand. I hit exactly this on my host: machine-learning stayed dead for three days after a PostgreSQL maintenance window.

This drops the PostgreSQL dependency from the machine-learning unit only; `immich-server` keeps it.

Evaluated via the existing test node (`immich.nix` and its test are identical on 5731769 and current `master` 6c59f45):
```
nixosTests.immich.nodes.machine.systemd.services.immich-machine-learning
before: { after = [ "network.target" "postgresql.target" ]; requires = [ "postgresql.target" ]; }
after:  { after = [ "network.target" ]; requires = [ ]; }
```
`nixosTests.immich` passes on x86_64-linux: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40273880946

AI disclosure: Claude Code (Claude Opus 5.5) helped diagnose the outage and drafted this change, the commit message and this description. I reviewed the diff and this text before submission. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579091
base-commit: 603012b5fd5ac376131e88e7423e22b706c1822f
