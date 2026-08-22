From: "notzorua" <notzorua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flakeguard: init at 0.2.0
Date: Sat, 22 Aug 2026 10:12:36 +0000
Message-ID: <555350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555350
X-GitHub-Login: notzorua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds flakeguard, which checks whether the accounts a flake executes code from have changed hands.

Every flake input means Nix downloads and runs code from a repository somebody else controls, and a typical configuration accumulates dozens once transitive inputs are counted. GitHub releases an account name when its owner renames, and anyone can claim it afterwards; this is called repojacking, and the protections against it have been bypassed repeatedly.

The lock file's narHash protects the pinned revision, but not the moment the input is updated. flakeguard reads flake.lock and reports inputs whose repository is gone, moved, archived or stale, and inputs whose account was created after the commit being pinned, which means the name changed hands.

Depth varies by forge and the README documents the gaps: GitHub needs no credentials, GitLab needs a token for the account checks, SourceHut and plain git support reachability and staleness only.

Upstream: https://github.com/notzorua/flakeguard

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555350
base-commit: 1e8cb31c7818df92de4de5bb74f2cf406194fc35
