From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Sun, 27 Sep 2026 17:31:52 +0000
Message-ID: <567569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update context-mode 1.0.143 -> 1.0.169. Release notes: https://github.com/mksglu/context-mode/releases/tag/v1.0.169 (see the 1.0.144-1.0.168 tags for the intervening versions).

The previous packaging only installed the MCP server payload, so nothing ever loaded context-mode's opencode plugin: `build/` was never copied, and `package.json`'s `main`/`exports` both point at `build/adapters/opencode/plugin.js`.

That entry is unbundled ESM resolving its dependencies through a `node_modules` directory the npm tarball does not contain, so copying `build/` alone isn't enough - opencode drops the plugin because it can't import zod. A shim fixes this:

- `build/server.js` is replaced with a re-export of the pre-bundled `server.bundle.mjs`, so the `@modelcontextprotocol/sdk` tree and its 16 dependencies never need resolving. Only `zod` is vendored (via `fetchzip`, so the tarball's top-level `package/` is stripped and it can be linked straight into `node_modules`).

Confirmed opencode loads the entry above via its named `ContextModePlugin` export, so no default-function wrapper is needed.

Also:
- Installs the 8 real agent skills bundled since a prior version (`installAgentSkills`'s auto-glob hard-fails on this tarball due to 2 duplicate `context-mode`-named skills under `configs/*/skills/`, so it's scoped manually to `skills/*/`).
- Drops `insight`, no longer shipped upstream.
- Automates the `zod` vendoring: it's now `passthru.zod` instead of a plain `let`-binding, with a new `update-zod.sh` chained onto `nix-update-script` (via the `sequence` combinator, same pattern `codex`'s `update-librusty.sh` uses) so `nix-update context-mode` resolves zod's required semver range from context-mode's own `package.json` and refreshes both the version and hash unattended.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567569
base-commit: ec63f4b01f177b7d8c92e7002e2d9292f886b67c
