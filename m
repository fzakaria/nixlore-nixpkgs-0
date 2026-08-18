From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Tue, 18 Aug 2026 22:00:05 +0000
Message-ID: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I let OpenCode+DeepSeek-Flash-v4 take a stab at this. Got something working, and verified it locally, but I'm unsure of how maintainable this is as I don't have any packaging experience with JS/TS codebases

---

[DeepSeek Harness (dsh)](https://github.com/deepseek-ai/deepseek-harness/), a plugin-based AI agent harness CLI with a web UI, built from the pnpm 11 monorepo.

These are the original steps I went through,

- init at 0.1.0-rc.7 The whole tree is shipped to $out/libexec/dsh because the CLI resolves workspace packages in-tree at runtime (linkWorkspacePackages). Scoped links from node_modules/.pnpm are mirrored into the root node_modules so the loader's bare import() of workspace specifiers resolves anywhere in the tree, and the wrapper passes --expose-internals as required by the HMR service and internal module loader.

- use makeBinaryWrapper Faster compiled wrapper instead of the shell-based makeWrapper; flag handling is equivalent since --add-flags is whitespace-split.

- narrow platforms and improve meta Only x86_64-linux has been verified (the optional binary packages that get dropped are x86-64 only); narrow platforms to match. Replace the marketing tagline in description with a factual one-liner and move the tagline into longDescription.

- add install check and boot smoke tests Run `dsh --version` in installCheckPhase on every build, and add passthru.tests: a testVersion check plus a web-boot test that boots the web profile and verifies it serves HTML, guarding the loader's bare import() of workspace specifiers and the --expose-internals requirement.

- fix platforms expression lib.platforms.x86_64-linux does not exist; use the literal single-platform list, as is conventional for x86_64-only packages.

- add nix-update-script support

  Tested with a fake rc.6 -> rc.7 upgrade

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/554081
base-commit: 7803a8f22f496ff684120bf0ea45096b2b4758f8
