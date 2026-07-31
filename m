From: "gmvar" <gmvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/greetd: generate INI-style config instead of TOML
Date: Fri, 31 Jul 2026 20:17:02 +0000
Message-ID: <547888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547888
X-GitHub-Login: gmvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetd replaced its TOML config parser with its own line-oriented "inish" format a while ago (see the mailing list threads linked in the issue). This format cannot represent multi-line strings, but `pkgs.formats.toml` serializes any Nix string containing a newline (e.g. a `default_session.command` written with `''...''` and shell line-continuations) as a TOML triple-quoted string, which greetd fails to parse ("expected equals sign on line, but found none").

This switches `services.greetd.settings` to `pkgs.formats.ini`, matching greetd's actual flat `[section]` / `key = value` shape, and adds a custom serializer that quotes and escapes string values (backslashes, quotes, newlines) using the exact escape rules greetd's parser (`inish` + `enquote`) expects. Multi-line commands now fit on one physical line and decode back byte-for-byte, verified against greetd's own source.

Also renames the generated file from `greetd.toml` to `greetd.conf`, matching greetd's current default name (cosmetic, since `--config` is always passed explicitly).

Resolves #527565

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: added `nixos/tests/greetd-multiline-command.nix`, reproducing the bug report's scenario and verifying greetd starts and login succeeds.
- [ ] Ran `nixpkgs-review` on this PR.
- Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: this contribution was substantially produced with Claude Code (claude-sonnet-5), under my review and direction; disclosed here and via the `Assisted-by:` commit trailer.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547888
base-commit: d55f6b59883c8b8680efea58eaf044920134f600
