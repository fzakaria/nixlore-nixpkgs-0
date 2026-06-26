From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Fri, 26 Jun 2026 15:08:29 +0000
Message-ID: <535702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds `nixos-render-docs` (a small Python package) in CI so that doc
builds use the renderer from the tree, instead of the one pinned to the
unstable channel.

## Motivation

The original driver (see #535662): new `nixos-render-docs` CLI flags cannot
be used in the same PR that introduces them.

`doc/default.nix` imports a pinned nixpkgs via `ci/default.nix`, so the doc
build invokes the channel-pinned nrd, not the in-tree one. Adding a flag and using it together therefore fails the
doc build, because the pinned nrd doesn't know the flag yet. Landing such a
change today requires:

1. merge the nrd change
2. wait for it to reach the unstable channel (and wait for its fixing if currently broken)
3. someone bumps `ci/pinned.json`
4. merge the usage change

After this PR we can land PRs like the linked one in one go.

## Secondary benefit

The renderer and `docs/style.css` must stay in sync, nrd emits the HTML structure that the style.css file targets. With nrd pinned to unstable channel while the stylesheet comes from the tree, a PR touching only one side can produce a visually broken manual. This only matters for local rendering during development and once docs are deployed from CI, which we don't do yet. Local rendering also uses the pinned ci version which means `ci view == local view != current code of nrd`

Since @NixOS/documentation-team is currently working on both concerns it might be a reasonable change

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535702
base-commit: fe059d3aea063a6572c4acbfee1e88527b56ba7c
