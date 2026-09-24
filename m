From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-annex: fix local bup special remotes with bup 0.34
Date: Thu, 24 Sep 2026 23:41:37 +0000
Message-ID: <566678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566678
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #566500.

The bup 0.34 update (#565549) changed how bup parses `--remote`: it now accepts only `[user@]host:[path]` or an `ssh://`/`bup://` URL. git-annex's bup special remote passes every `buprepo=` via `-r`, so `initremote`, `copy` and `get` fail with `remote PATH has no colon` for a bup remote whose buprepo is a local path. That's the `bup remote` failure Hydra shows on master for both x86_64-linux (https://hydra.nixos.org/build/346774193) and aarch64-darwin (https://hydra.nixos.org/build/346774093), but it isn't only the check phase: those remotes are broken at runtime too, so skipping the test would just hide it.

This adds a small patch to `Remote/Bup.hs` that passes local-path repositories with bup's global `--bup-dir` (`-d`) option instead, which is long-standing and present in bup 0.33 as well. The empty buprepo (bup's default repository) and `host:path` remotes still go through `-r` exactly as before. Upstream hasn't fixed this: `bupParams` is unchanged in 10.20260901 and in git-annex master as of 7c2e8019c98c, and it hasn't been reported there yet.

I'm targeting master because the breakage arrived with the bup bump on master, and the rebuild is small (git-annex and the handful of packages that depend on it, mostly the datalad family). haskell-updates (git-annex 10.20260901, also with bup 0.34) needs this too: the patch applies there unchanged (offset 2), but haskell-updates adds `git-annex-crypton-1.1.patch` at the same spot in the patches list, so the next master merge into haskell-updates should keep both entries. I'm happy to open the haskell-updates side as well if that's preferred.

I used Claude Code (claude-opus-5-5) to diagnose the failure, write the patch, run the builds and tests below, and draft this description. I've reviewed the change and the results, and the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. The check phase passes on both platforms with `bup remote` OK in every repository mode (darwin keeps nixpkgs' usual `-p '!/addurl/'`). In a smoke test on aarch64-darwin with the built git-annex and bup 0.34, a remote with `buprepo=/abs/path` handles `initremote`, `copy --to`, `drop`, `get --from` and `fsck --from`, which covers every bup call git-annex makes (init, split, join).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Smoke test
With `git-annex`, `bup`, `git` and `coreutils` from this branch on `PATH`:
```bash
set -euxo pipefail
work=$(mktemp -d)
export HOME=$work/home GIT_CONFIG_NOSYSTEM=1
mkdir -p "$HOME"
git config --global user.name smoke
git config --global user.email smoke@example.invalid
git config --global init.defaultBranch main
cd "$work"
git init -q repo
cd repo
git annex init smoke
echo hello > file
git annex add file
git commit -qm add
git annex initremote foo type=bup encryption=none buprepo="$work/bup"
git annex copy file --to foo
git annex drop file
git annex get file --from foo
git annex fsck file --from foo
test "$(cat file)" = hello
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566678
base-commit: 8f7e2b572b5165e92fed54d8fc3d2358b6bbd376
