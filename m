From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/journald: convert to RFC42-style settings
Date: Fri, 27 Feb 2026 04:08:45 +0000
Message-ID: <494576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494576
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces `services.journald`'s individual options and `extraConfig` with a freeform `services.journald.settings.Journal` submodule, per [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).

Users can now set any `journald.conf(5)` option directly instead of relying on `extraConfig`.

| Old | New |
|---|---|
| `extraConfig` | removed -- use `settings.Journal` |
| `storage` | `settings.Journal.Storage` |
| `rateLimitInterval` | `settings.Journal.RateLimitIntervalSec` |
| `rateLimitBurst` | `settings.Journal.RateLimitBurst` |
| `audit` | `settings.Journal.Audit` |
| `forwardToSyslog` | `settings.Journal.ForwardToSyslog` |
| `console` | `settings.Journal.TTYPath` |

All old paths except `extraConfig` have `mkRenamedOptionModule` aliases. The old `console` option implicitly set `ForwardToConsole=yes`. That's gone, set both explicitly now. Nobody in the tree used it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494576
base-commit: ca095053c8aaf4e4e640ffad04f4ec03ba6a9938
