From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/glances: add passwordFile option
Date: Sat, 10 Oct 2026 22:02:19 +0000
Message-ID: <572617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572617
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes

Fixes #572524

Add `services.glances.passwordFile` to allow providing the web/server interface password as a plain-text secret file (e.g. via sops-nix or agenix):
- the secret is delivered to the systemd service through `LoadCredential`
- an `ExecStartPre` step reads the plain password from the credential, hashes it, and writes `<username>.pwd` into a `RuntimeDirectory` (`XDG_CONFIG_HOME=/run/glances`);
  - see the [glances quickstart](https://glances.readthedocs.io/en/latest/quickstart.html#how-do-you-protect-your-server-or-web-server-with-a-login-password) about how `<login>.pwd` file is used ; the [docker docs](https://glances.readthedocs.io/en/latest/docker.html#how-to-protect-your-dockerized-server-or-web-server-with-a-login-password) document the same flow
  - :warning: the docs document the file's purpose (avoid prompting on *subsequent* runs) but not its content: the exact `salt$pbkdf2-sha256` hash format is only specified by [`glances/password.py`](https://github.com/nicolargo/glances/blob/master/glances/password.py), so this module does rely on an _undocumented_ contract ; challenges are very welcome here; the cleaner long-term fix would be an upstream glances feature reading the plain password directly from a file (e.g. a documented `--password-from-file` option)
- the hash is regenerated on every service start;
- `-u <username> --password` are passed to glances, which then loads the hashed file instead of prompting.

A new `services.glances.username` option (default `"glances"`) covers non-default usernames, since glances derives the `.pwd` filename from the username.

### Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true`?
- [x] Made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested, as applicable: `nixosTests.glances` gained a `machine_password` node asserting that unauthenticated and wrong-password requests are rejected (401) and that the password from `passwordFile` is accepted. Please run the VM test in CI.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), and the formatting matches the source tree (nixfmt)
- [x] Commit message follows [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572617
base-commit: a0b3690edfa2fde0d521ed0692e7b5d0a1d2f904
