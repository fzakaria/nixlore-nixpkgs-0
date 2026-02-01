From: "Scalamando" <Scalamando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vue-language-server: keep .d.ts files in build
Date: Sun, 01 Feb 2026 12:19:23 +0000
Message-ID: <485917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485917
X-GitHub-Login: Scalamando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v3.2.0, vue-language-server replaced dynamic type generation with static files (see [this PR](https://github.com/vuejs/language-tools/pull/5872)). The current package build removes all `*.ts` files, including the now-required `.d.ts` files, since they aren’t generated at runtime anymore. Removing the `.d.ts` files leads to confusing lsp errors in vue files (e.g. v-for always typing items as `any`). This PR simply excludes `.d.ts` files from removal.

For vue-language-server to work correctly, only the `.d.ts` files in `packages/language-core/types` are needed. There are more `.d.ts` files in `test-workspace` (currently four small files) that could potentially be removed, but I didn’t want to overcomplicate the cleanup.

@friedow This should probably be merged before #483107, since the package is currently partly broken, right?
This is my first contribution to nixpkgs, so I hope tagging you is okay!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/485917
base-commit: 732aaade1ad389817ba350a4febc01ab269f6a52
