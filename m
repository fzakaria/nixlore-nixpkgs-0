From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/imapgoose: init module
Date: Mon, 20 Jul 2026 01:42:12 +0000
Message-ID: <543668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543668
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a `services.imapgoose` NixOS module for [imapgoose](https://git.sr.ht/~whynothugo/ImapGoose), a daemon by @WhyNotHugo (`shotman` `pimsync` `candyboot` `wayidle` `libdav`) that keeps local Maildir directories synchronised with IMAP servers (offlineimap-style bidirectional sync with real-time IMAP `NOTIFY`). The package already exists in nixpkgs; this adds the service. The `imapgoose` package was introduced by me, it seems to have some active use as seen by issues/PR made by others aside from me, and I did promise a module :D.

Because imapgoose runs one process per user, the module is organised as **per-user instances** — each `instances.<name>` becomes its own `imapgoose-<name>` systemd unit running as its own user, with its own config, state directory, and Maildirs:
```nix
services.imapgoose.instances = {
  alice = {                       # `user` defaults to the instance name
    accounts.personal = {
      server = "imap.example.com";
      username = "alice@example.com";
      passwordCommand = [ "pass" "show" "email/personal" ];
      localPath = "/home/alice/mail/personal";
      postSyncCommand = [ "notmuch" "new" ];
    };
  };
  bob = {
    user = "bob";                 # set explicitly when instance name ≠ user
    accounts.work = {
      server = "imap.example.org";
      username = "bob@example.org";
      passwordCommand = [ "cat" "/run/secrets/bob-imap" ];
      localPath = "/home/bob/mail/work";
    };
  };
};
```
A single user with multiple IMAP accounts is just one instance with several `accounts.<name>` entries.

Details:

- Each `accounts.<name>` submodule maps to imapgoose's `scfg` directives (`server`/`port`, `username`, `password-cmd`, `local-path`, `max-connections`, `post-sync-cmd`, `ignore`, and `plaintext` — exposed as `disableTLS`, which requires imapgoose ≥ 0.5.4); tokens are escaped when rendered.
- Passwords are never written to the store — only `passwordCommand` is (the generated config is secret-free by construction), so the config file being world-readable in the store is intentional.
- Hardened `systemd` unit per instance (`ProtectSystem=strict`, restricted syscalls/address families incl. `AF_NETLINK` for `getaddrinfo`, empty capability set). `ProtectHome` is deliberately left unset because Maildirs live under `/home`; each account's `localPath` is added to that instance's `ReadWritePaths`.
- Per-instance SQLite status databases are isolated under `StateDirectory` (`/var/lib/imapgoose/<name>`) via `XDG_STATE_HOME`, so instances can't collide on imapgoose's flat per-account db filenames. A per-instance `stateDir` option can relocate them — e.g. onto an encrypted filesystem alongside the Maildir, so the sync state is stored at rest with the mail it describes.
- Each account's Maildir (and its immediate parent) is created via `systemd.tmpfiles` if missing, owned by the instance's user, so the `ReadWritePaths=` bind-mount succeeds on first start.
- Assertions reject an instance with no accounts, empty `passwordCommand`, `maxConnections < 2`, and non-absolute `localPath`.
- The module is inert by default: an empty `instances` set generates nothing.

Includes a dovecot-backed NixOS VM test (`nixosTests.imapgoose`) with **two** OS users, asserting each user's mail syncs into their own Maildir *owned by that user* (and their status dbs likewise), that the two `imapgoose-<name>` units are distinct and active, and a live `NOTIFY`-driven pull of a message appended after the daemon is running. Plus a release-notes entry.

###### Motivating use case: encrypted mail at rest

The `stateDir` option grew out of running this on a headless server where a user (`charlie`) keeps their mail on an on-demand **encrypted** dataset that is only unlocked interactively. Pointing `stateDir` at that dataset keeps imapgoose's SQLite sync state encrypted at rest alongside the mail it describes, instead of leaving that metadata behind in the default `/var/lib`:
```nix
services.imapgoose.instances.charlie = {
  stateDir = "/home/charlie/.mail/.imapgoose-state";   # on the encrypted dataset
  accounts.personal = {
    server = "imap.example.com";
    username = "charlie@example.com";
    passwordCommand = [ "cat" config.sops.secrets.charlie-imap.path ];
    localPath = "/home/charlie/.mail/personal";
  };
};
```
Because each instance is a plain systemd unit, `imapgoose-charlie.service` can be bound to the encrypted mount (`bindsTo`/`partOf` + `unitConfig.ConditionPathIsMountPoint`), so it starts only while the dataset is unlocked and is stopped gracefully before it is unmounted.

I have been running this, syncing email without issue on my own box.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: N/A (Linux-only service module).
- [x] Tested via a NixOS test (`nix-build -A nixosTests.imapgoose`), passing.
- Tested compilation of all packages that depend on this change: N/A — module-only change, no package rebuilds.
- [x] Formatted the changed files with `nix fmt` (treefmt).
- [x] Added a release notes entry (`nixos/doc/manual/release-notes/rl-2611.section.md`).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

imapgoose pkg maintainer:
cc @philocalyst

###### Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543668
base-commit: fa465a5e1bf7a5d2a5aee6901b8cdfdbb6fd6db0
