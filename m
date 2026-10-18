From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Sun, 18 Oct 2026 06:20:06 +0000
Message-ID: <575504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update EasyTier to 2.7.0.

Upstream: [release notes](https://github.com/EasyTier/EasyTier/releases/tag/v2.7.0), [full diff v2.6.4...v2.7.0](https://github.com/EasyTier/EasyTier/compare/v2.6.4...v2.7.0).

Highlights: the core was split into a portable `easytier-core` crate, `easytier-web` gained central network management, the WireGuard portal now supports multiple named clients, credentials/ACL can be managed dynamically, plus `--socket-mark` (`SO_MARK`/fwmark) and configurable TCP STUN servers. Rust sources grew from ~304 to ~584 files.

Two user-visible breaking changes from upstream, both handled by the second commit where a doc update is enough:

- `--config-server` now requires a full URL. The bare-token shorthand (`<token>`) that earlier versions accepted for the official server is rejected at startup with `ERROR CORE: error=failed to parse config server URL: relative URL without a base`. The option descriptions of both `nixos/modules/services/networking/easytier.nix` and the package's `service.nix` are updated accordingly.
- The WireGuard portal configuration was reworked: `client_cidr` and the `wg://host:port/CIDR` form are gone, replaced by a server private key and named `clients`. This is only reachable through the free-form `extraSettings` / `settings`, so no module code changes; the old key is silently ignored by the TOML loader, so affected users must migrate to `vpn_portal_config = { wireguard_listen, wireguard_private_key, clients = [ { name, virtual_ip } ] }`.

The first commit also carries a one-line `Cargo.toml` patch. 2.7.0 builds fine with plain `cargo build`, but the `cargo-auditable` hook used by `rustPlatform.buildRustPackage` fails: it runs `cargo metadata --features <features of the crate being built>`, and cargo applies that feature list to every workspace member. `easytier` enables a feature called `smoltcp`, while `easytier-core` only reaches its optional `smoltcp` dependency through `dep:smoltcp`, which suppresses the implicit same-name feature:
```
package `easytier-core v2.7.0` does not have feature `smoltcp`
```
The patch restores the feature name (`smoltcp = ["dep:smoltcp"]`) without changing the build: `cargo tree -e features -p easytier-core` is identical before and after, and `.dep-v0` (SBOM) is still embedded in the binaries. This unblocks the update that `nixpkgs-update` has been failing on since 2026-10-11. Upstream has not been notified yet; the alias is a workaround that can be dropped once they rename the feature or add the alias themselves.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    `easytier-core --version` and `easytier-cli --version` report 2.7.0 and the `postInstall` shell completions are generated; `easytier-web` was built but not started (it needs a database).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    3 packages built (`easytier`, `terracotta`, `hmcl`); see the result comment below.
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
    Not added: the breaking parts are upstream CLI/config changes, and the `configServer` one is now documented in the module options.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
    Only option descriptions changed.

Verification done locally on x86_64-linux:

| Check | Result |
| --- | --- |
| `nix-build -A easytier` | success, 17m50s |
| `easytier-core` / `easytier-cli` `--version` | 2.7.0 |
| `.dep-v0` SBOM section | present (cargo-auditable path exercised, i.e. the patched code path) |
| `nix-build -A terracotta` (reverse dependency) | success |
| `nixosTests.easytier` | pass |
| `nixosTests.easytier-modular` | pass |

## Notes

- v2.7.0 is still flagged as a pre-release upstream (latest stable is v2.6.4, 2026-05-12). It is bumped because upstream has kept 2.7.x in pre-release for a while and the repository's `updateScript` already picks it up: the 2026-10-11 `nixpkgs-update` run failed only on the `cargo-auditable` issue fixed here ([log](https://nixpkgs-update-logs.nixos.org/easytier/2026-10-11.log)).
- Package size shrinks slightly overall (73.7 MiB vs 79.2 MiB); `easytier-web` grows by ~8 MiB because of the new management backend dependencies.

## Automation/AI disclosure

This change was prepared with AI assistance (`pi` 1.3.0, model DeepSeek V4.1 Flash); the commits carry the corresponding `Assisted-by:` trailer. The submitting maintainer reviewed the change and the verification results above, and takes responsibility for it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575504
base-commit: 11e585198e5e53839ffd5c67a7f29332de86aed3
