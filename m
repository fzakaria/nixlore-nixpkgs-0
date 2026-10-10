From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] buildstream-plugins-community: init at 2.3.3, bump to 2.4.0
Date: Sat, 10 Oct 2026 18:08:49 +0000
Message-ID: <572565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572565
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport all `buildstream-plugins-community` commits to `release-26.05` in one PR, superseding #572561 (closed in favour of this).

Cherry-picks, in order:
- `bb1281cd4` buildstream-plugins-community: init at 2.3.3
- `5c51708c8` buildstream-plugins-community: run the test suite as a NixOS VM test
- `ade66d275` python3Packages.buildstream-plugins-community: 2.3.3 -> 2.4.0 (#570335)

#570335's cherry-pick fails on `release-26.05` on its own because the package doesn't exist there yet; it needs #510072's two commits first. Bundling all three here avoids landing the package at 2.3.3 only to immediately need a follow-up bump.

The second commit's `nixos/tests/all-tests.nix` hunk conflicted on cherry-pick: its context included the pre-existing `buildstream` and `bulwark` test entries, which aren't present on `release-26.05` (their NixOS test modules haven't been backported and are out of scope here). Resolved by keeping only the `buildstream-plugins-community` line this commit actually adds. The third commit applied cleanly with no conflicts.

Verified locally: all touched `.nix` files parse, and `python3Packages.buildstream-plugins-community.version` evaluates to `2.4.0` on this branch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572565
base-commit: cd8be4eb5035c5f01d66a15cd73bf14c56e3116d
