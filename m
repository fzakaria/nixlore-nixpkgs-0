From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mitmproxy: drop unused msgpack dependency
Date: Sat, 01 Aug 2026 08:38:02 +0000
Message-ID: <548007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548007
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream change: https://github.com/mitmproxy/mitmproxy/pull/8319

MsgPack rendering has been provided by `mitmproxy-rs` since mitmproxy 12, so mitmproxy's Python `msgpack` dependency is unused. Remove it from mitmproxy and declare it directly in mitmproxy2swagger, which still requires it.

Assisted by OpenAI Codex (gpt-5.6-sol-xhigh).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`nixpkgs-review rev HEAD --no-shell` was attempted with an 8 GiB memory cap (through `systemd-run`), but the Nix evaluator reached the cap and was OOM-killed. The affected packages and `nixosTests.mitmproxy` were built separately and passed.

Additional checks:

- Ran `mitmproxy`, `mitmdump`, and `mitmweb` with `--version`.
- Ran `mitmproxy2swagger --help`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548007
base-commit: cb73bff643b27b72994ddda0f98cb1cc6ed58c9c
