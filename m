From: "archfill" <archfill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/1password-gui: add MCP server wrapper
Date: Thu, 02 Jul 2026 01:34:53 +0000
Message-ID: <537630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537630
X-GitHub-Login: archfill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add an optional NixOS module wrapper for the bundled 1Password Environments MCP server, using the canonical command name `1password-mcp`.

The upstream Linux installer creates a dedicated `onepassword-mcp` group and sets the setgid bit on the MCP server so the 1Password desktop app can validate local MCP clients via Linux peer credentials.

The packaged stable release bundles `1password-mcp`, while the older packaged beta release still bundles `onepassword-mcp`. The package normalizes both layouts so the module can consistently expose `/run/wrappers/bin/1password-mcp`, retains the legacy package path, and patches the actual binary rather than a symlink.

This mirrors the existing NixOS integration style used for 1Password browser support and CLI desktop integration.

I could not find an existing nixpkgs issue or PR for wrapping `1password-mcp` with the dedicated `onepassword-mcp` group.

Related, but not a duplicate: #258139 covers `op` desktop integration, whereas this PR handles the bundled 1Password Environments MCP server.

Automation disclosure: this PR was prepared with assistance from OpenAI Codex. I reviewed the changes and verified the behavior locally on my NixOS machine. The commit includes the required `Assisted-by:` trailer.

## Testing

- `treefmt nixos/modules/programs/_1password-gui.nix nixos/modules/misc/ids.nix pkgs/by-name/_1/_1password-gui/linux.nix`
- `nix-instantiate --parse nixos/modules/programs/_1password-gui.nix`
- `nix-instantiate --parse nixos/modules/misc/ids.nix`
- `nix-instantiate --parse pkgs/by-name/_1/_1password-gui/linux.nix`
- `git diff --check`
- evaluated `programs._1password-gui.mcpServer.enable = true` with both stable and beta packages
- evaluated the disabled case and confirmed `security.wrappers."1password-mcp"` is absent
- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A _1password-gui --no-out-link`
- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A _1password-gui-beta --no-out-link`
- verified the stable and beta package outputs expose both MCP server names with the expected relative symlink direction
- verified the actual stable and beta MCP binaries have the Nix interpreter and RUNPATH
- ran `nixpkgs-review wip` against the latest `master`; `_1password-gui` and `_1password-gui-beta` both built successfully
- ran an ad hoc KVM-backed `nixosTest` for stable and beta, verifying GID 31003, `/run/wrappers/bin/1password-mcp`, ownership `root:onepassword-mcp`, mode `2511` with setgid, absence of the legacy wrapper name, package symlink direction, and initialization through the wrapper as a regular user
- verified 1Password MCP authentication succeeds locally

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537630
base-commit: 97478ef76c1f4c40b12fd4a42c1feba41e60650d
