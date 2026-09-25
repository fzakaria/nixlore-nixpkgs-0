From: "devfbe" <devfbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/paperless: run paperless-manage through systemd-run
Date: Fri, 25 Sep 2026 13:07:03 +0000
Message-ID: <566842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566842
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.paperless.environmentFile` is documented as a systemd `EnvironmentFile`, and the services load it as one. The `paperless-manage` wrapper, however, `source`s the same file with bash. The two parsers disagree on quoting: systemd takes an unquoted value verbatim, bash strips its quotes. A valid systemd env file such as
```
PAPERLESS_SOCIALACCOUNT_PROVIDERS={"openid_connect": {"APPS": [...]}}
```
therefore works for the services, but `paperless-manage` fails in `paperless/settings` with `json.decoder.JSONDecodeError: Expecting property name enclosed in double quotes`, so every management command (reindex, createsuperuser, shell, ...) is unusable on such a setup.

This PR makes the wrapper use systemd's parser instead of re-implementing it in bash. It runs `manage.py` through `systemd-run --wait --pipe --pty` as `cfg.user` with the same `EnvironmentFile=` list as the services and the same static environment (`systemd.globalEnvironment // env`, the merge used for NixOS services). The same pattern is already used by other modules (lasuite-docs, lasuite-drive, atticd, gotosocial, linkding, dawarich).

`paperless-exporter` runs as `cfg.user`, which cannot start transient units. It no longer goes through the wrapper. Instead it gets `EnvironmentFile=` and `environment` from systemd like the other services, depends on `paperless-secret-key.service`, and calls the paperless binary directly.

Behaviour changes:
- `paperless-manage` needs root (or polkit), because it starts a transient unit. If `environmentFile` is readable by root only, this is no change, since the old wrapper had to read it before switching users. The paperless user can no longer call the wrapper directly.
- The caller's environment is no longer forwarded (previously `sudo -E`).
- Stdin/stdout piping (`paperless-manage shell < script.py`), interactive use (pty) and exit codes work as before.

The NixOS test now sets an `environmentFile` with an unquoted JSON value and checks that `paperless-manage` sees it. That subtest fails against the current module and passes with this change.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.paperless`
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`: the new wrapper on a production paperless-ngx 3.1.3 instance (check, shell via pipe and pty, exit codes, env parity with the services)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change was developed with the help of Claude Code (Claude Opus 5.5). I reviewed the diff and tested it as described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566842
base-commit: cb8acbd37adcf44e9051761bf3fca8c9092837d9
