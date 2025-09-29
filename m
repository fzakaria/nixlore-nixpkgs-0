From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 18:34:32 +0000
Message-ID: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, claude-code uses a vendored package lock to build the npm package because its source code is not publicly available. This requires a custom update logic and results in rather large diffs between versions. This PR tries to simplify the derivation as follows:

- Use the binaries published by Anthropic for their install script: <https://claude.ai/install.sh>
- The manifest.json is downloaded and processed with jq to contain only the entries required by nix.
- A sha256 hash is already precomputed and is prefixed with `sha256:` to be used with the hash parameter of nix (i.e., it is given as a digest).
- The updateScript simply replaces the manifest.json file which is idempotent.
- Less workarounds are required for the actual derivation as no build step is required.
- I added myself as a co-maintainer.
- Updated the package to the lastest version (v2.0.0) in a separate commit.

I added the resulting package to my personal configuration and so far had no issues whatsoever and auto-updates work reliably. The only thing I'm not sure about is the `sha256:` prefix. It seems to be supported by nix, but this behavior doesn't seem to be documented anywhere. We could also replace `hash = "sha256:xxx"` with `sha256 = "xxx"`, but it seems that this way of specifying hashes is going to be deprecated in the future.

Happy about any kind of feedback for this since it's basically a rewrite of the package derivation.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447265
base-commit: b71d5fb26af9c12377192522fc79f89e50554c22
