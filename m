From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 05:29:38 +0000
Message-ID: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add TypeScript type checking for `ci/github-script/` JavaScript files to catch bugs at development time rather than in production.

## Motivation

While reviewing PR #456481, I found several bugs that TypeScript's --checkJs mode catches automatically:
- Set.length instead of Set.size (silent failure)
- Undeclared loop variables (implicit globals)
- Missing required function parameters
- Incorrect API usage

## Changes

Infrastructure (commit 1):
- Add jsconfig.json with checkJs: true
- Add typescript and @types/node as devDependencies

Bug fixes (commits 2-8):
- commits.js: Add missing core parameter, declare loop variable
- bot.js: Add missing workflowRunId to artifact downloads, fix Date arithmetic
- reviews.js: Mark optional parameter as optional in JSDoc
- merge.js: Add default values for optional parameters
- withRateLimit.js: Suppress errors for untyped bottleneck package
- supportedBranches.js: Replace deprecated module.parent

CI integration (commit 9):
- Add typecheck-ci-scripts derivation in ci/github-script/default.nix
- Expose via nix-build ci -A typecheck-ci-scripts
- Add typecheck-ci-scripts command to repository's nix-shell
- Update documentation in both ci/README.md and ci/github-script/README.md

I didn't wire this into any ran-by-CI workflow because I ran out of time. But having it here is a step in that direction.

## Testing

Run `nix-build ci -A typecheck-ci-scripts` or `nix-shell --run typecheck-ci-scripts`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485846
base-commit: 89b07279b5c8dcf6692031cc7e983b3447f1f4e3
