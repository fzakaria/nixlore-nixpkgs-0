From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zammad: fix PGP integration
Date: Wed, 21 Oct 2026 09:55:25 +0000
Message-ID: <576760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576760
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the PGP integration of Zammad. #478033 adds `gnupg` to the path of `zammad-web`, which fixes the "gpg command not found" error in the admin interface but is not enough to make the integration work. There are two further problems:

1. **`gpg-agent` fails to start.** Zammad creates temporary GnuPG homes below `Rails.root.join('tmp')`. On NixOS `Rails.root` is the store path, so the agent socket path ends up at about 113 bytes (`/nix/store/<hash>-zammad-7.2.2/tmp/zammad-gnupg-keyring<date>-<pid>-<rand>/S.gpg-agent`), above the 108 byte limit for unix sockets. The agent exits with status 2 and every operation involving a secret key fails with "There was an unknown PGP error". This is the agent problem reported by @lennartmueh in #478033. The package now resolves the `tmp` symlink, so the keyrings are created below `/var/lib/zammad/tmp` instead.

2. **The background worker has no `gpg`.** Signing and encrypting outgoing mails and decrypting incoming mails happen in `zammad-worker`. Without `gpg` there, `SecureMailing::PGP.active?` returns `false` and Zammad skips PGP without an error. With only the change from #478033, a mail where the agent selected "sign" and "encrypt" is sent **in plaintext**. The module now adds `gnupg` to the path of all Zammad services, without a separate option, since PGP is already enabled or disabled in Zammad's own settings.

`nixosTests.zammad` now checks both: it imports a passphrase protected secret key in the context of `zammad-web`, then signs, encrypts, decrypts and verifies a mail in the context of `zammad-worker`. It also checks that no `gpg-agent` processes or temporary keyrings are left behind.

To reproduce the failures, run the new test against the code from master:

    git checkout origin/master -- pkgs/by-name/za/zammad nixos/modules/services/development/zammad.nix
    nix-build -A nixosTests.zammad

- without the package change: the key import fails with `gpg-agent ... exit status 2`
- without the module change: the worker step fails with `PGP integration is not active`

Closes #478032
Supersedes #478033. Thanks @dolphinau for the initial investigation.

### AI disclosure

Developed with Claude Code (Claude Opus 5.5): finding the root causes, the package and module changes, the NixOS test, and drafts of the commit messages and this description. I reviewed all changes and confirmed the behaviour with the VM test, including that it fails without either part of the fix.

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576760
base-commit: 5c9dc8c068e6147e979aba2b246da0286ac37e25
