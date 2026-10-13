From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openclaw: 2026.6.33 -> 2026.10.3, rolldown: 1.0.0 -> 1.2.9
Date: Tue, 13 Oct 2026 21:30:30 +0000
Message-ID: <573781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573781
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update OpenClaw from 2026.6.33 to 2026.10.3, and rolldown (which openclaw's build swaps in for the npm-installed one) from 1.0.0 to 1.2.9.

- openclaw changelog: https://github.com/openclaw/openclaw/releases/tag/v2026.10.3
- rolldown changelog: https://github.com/rolldown/rolldown/blob/v1.2.9/CHANGELOG.md

Fixes: #567648 #567650 #567653 #567654 #568629

### rolldown

- `@rolldown/pluginutils` is no longer in the rolldown monorepo and is now consumed from npm, so it's installed from `node_modules` instead of built from `packages/pluginutils`. The output layout (`lib/node_modules/@rolldown/pluginutils`) is unchanged.
- Add `passthru.updateScript = nix-update-script { };`
- openclaw is the only consumer of this package in nixpkgs.

### openclaw

- Switch to Node.js 24: upstream now requires `node >=24.16.0`.
- Set `OPENCLAW_TSDOWN_MAX_OLD_SPACE_MB = "8192"`: the build script now aborts when it can't see a cgroup memory limit (as in the Nix sandbox) rather than guessing a heap size. 8192 matches what upstream's own Dockerfiles use.
- Fetch pnpm deps with `--package-import-method=hardlink`. Upstream now sets `packageImportMethod: clone-or-copy`, and since `fetchPnpmDeps` installs packages for every platform (including multi-hundred-MB Codex and claude-agent-sdk binaries), filesystems without reflink support end up with a full second copy of all 1725 packages. In my testing the fetch failed with `ERR_PNPM_ENOSPC` after using more than 18G of scratch space; with hardlinks it fits in under 16G.
  - This only affects the fetcher, whose `node_modules` is discarded, so the fetched store and its hash are unchanged. The build phase keeps `pnpmConfigHook`'s `clone-or-copy`, which is needed there because the store is in `/nix/store` (see #426636). Openclaw is a bit of an exception, because of how many packages it depends on, but it may make sense to have `fetchPnpmDeps` set it by default in other packages as well.
- Install `packages/`: `node_modules/@openclaw/*` workspace packages (e.g. `@openclaw/ai`, needed at runtime) now symlink into it.
- Remove the dangling `@openclaw/example-ai-chat` workspace link.

### Testing

- `nix-build -A rolldown --check` reproduces bit-for-bit; bundled a small module with the built rolldown as a smoke test.
- `nix-build -A openclaw` succeeds; `versionCheckHook` passes (`OpenClaw 2026.10.3`), `openclaw --help` runs, and bash/fish/zsh completions are generated.

AI disclosure: the investigation, package changes, commit messages and this PR description were drafted with Claude Code (Claude Opus 5.5), and I reviewed and tested them. Both commits carry an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573781
base-commit: 55bfb4d7437bd4e09ab7cba58a43bd68eb310044
