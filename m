From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tailscale: pass auth key to tailscale up as a file
Date: Wed, 18 Nov 2026 07:33:30 +0000
Message-ID: <589793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589793
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #572160

## Problem

Autoconnect passes the auth key to `tailscale up` on the command line, so the key leaks in two ways:

- **Process list.** While `tailscale up` runs, any local user can read the key through `ps` or `/proc/<pid>/cmdline`.
- **Journal.** When `tailscale up` refuses to run, it prints a suggested command that includes `--auth-key=<the key>`, and that command ends up in the journal.

## Fix

1. The unit writes the key to a file in its own `RuntimeDirectory`, with mode 0600.
2. It passes `--auth-key file:<path>` to `tailscale up`.

`tailscale up` then reads the key itself, and the error message shows the path instead of the key.

The file is written with bash builtins only, so the key never appears in any process's arguments.

## Alternatives considered

- **`--auth-key file:${authKeyFile}` (the approach suggested in the issue).** tailscale reads the whole file as the key, so the `?ephemeral=…&preauthorized=…` suffix from `authKeyParameters` could no longer be appended.

## Notes

- `file:` support in `--auth-key` exists since tailscale v1.40.
- The runtime directory is removed when the unit stops.

The code change was drafted with Claude Code (claude-opus-5-5) and reviewed and tested by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (none exist for tailscale; they would need a control server)
  - [x] Tested on a NixOS host (tailscale 1.104.6): autoconnect logs in with an OAuth client secret and `authKeyParameters`; when `tailscale up` refuses to run, the journal shows `--auth-key=file:/run/tailscaled-autoconnect/auth-key`, not the key.
- [NixOS Release Notes]
  - [ ] Module update: when the change is significant.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589793
base-commit: 41d31f02e7e34fd642a2b3baa8d688c1b2541f35
