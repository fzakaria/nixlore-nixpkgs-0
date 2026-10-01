From: "devfbe" <devfbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rspamd: drop redundant type attribute from worker blocks
Date: Thu, 01 Oct 2026 00:08:47 +0000
Message-ID: <568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568821
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS rspamd module renders every worker block as `worker "<type>" { type = "<type>"; … }`. rspamd takes the worker type from the block key (`src/libserver/cfg_rcl.cxx`, `rspamd_rcl_worker_handler`: `const auto *worker_type = key;`), and `type` is not in the handler's known worker attributes (`bind_socket`, `listen`, `bind`, `count`, `max_files`, `max_core`, `enabled`). So every configured worker logs `unknown worker attribute: type; worker type: <type>` at each start, with no effect on the configuration. This removes the redundant line; the block key already carries the type, so there is no behaviour change.

Checked against rspamd 4.2.0's source. On a host using the module, `rspamadm configtest` on the generated `rspamd.conf` prints the two warnings (controller, rspamd_proxy); with the line removed it prints none and still reports `syntax OK`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: all six `nixosTests.rspamd` variants (simple, bindports, deprecated, ipv4only, customLuaRules, postfixIntegration) pass on this branch's base (f2e16882cd75) with the change applied.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure:** the analysis (reading rspamd's source), the change, this description and the test runs were done with Claude Code (Claude Opus 5.5); the commit carries an `Assisted-by:` trailer. Opened as a draft until I have reviewed it myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568821
base-commit: f2e16882cd75b5180bf14f77740fcb8643b35c10
