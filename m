From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchsvn: add tag parameter support
Date: Tue, 10 Feb 2026 19:26:26 +0000
Message-ID: <489173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489173
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds cleaner API for specifying SVN repository paths with two new parameters:

- `path`: subdirectory within the repo (e.g., `"trunk"`, `"branches/foo"`)
- `tag`: shorthand that expands to `"tags/${tag}"`

These are mutually exclusive.

When `tag` is set, the derivation `name` defaults to `${repo}-${tag}` (no `-r${rev}` suffix), since the tag already uniquely identifies the build.

## Usage
```nix
# Fetch from trunk (new style - cleaner base URL)
fetchsvn {
  url = "svn://svn.code.sf.net/p/msieve/code";
  path = "trunk";
  rev = "1056";
  hash = "...";
}

# Fetch a tag — derivation name is "code-1.53"
fetchsvn {
  url = "svn://svn.code.sf.net/p/msieve/code";
  tag = "1.53";
  hash = "...";
}

# Fetch a branch
fetchsvn {
  url = "svn://svn.code.sf.net/p/example/code";
  path = "branches/feature";
  rev = "456";
  hash = "...";
}
```
## Backwards Compatibility

Existing URLs with paths still work:
```nix
# This still works (no change needed)
fetchsvn {
  url = "svn://svn.code.sf.net/p/msieve/code/trunk";
  rev = "1056";
  hash = "...";
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489173
base-commit: 1af53e55f1bc56e877a98a5fc6d2383db6deddc4
