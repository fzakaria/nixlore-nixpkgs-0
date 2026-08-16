From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests: filter out nspawn tests on darwin
Date: Sun, 16 Aug 2026 23:56:00 +0000
Message-ID: <553474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553474
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, an attempt to build `git.tests` results in failure to eval
because of unsupported system (nspawn requires systemd).

Commits:

- **nixos/tests: mark nspawn tests as Linux-only**
- **nixos/tests: filter tests unavailable on the host**

How this can be tested:

For qemu based tests:
```
$ nix eval .#legacyPackages.aarch64-darwin.nixosTests.firefox.meta.platforms
[ "x86_64-linux" "aarch64-linux" ... "aarch64-darwin" ]
```
For nspawn based tests:
```
$ nix eval .#legacyPackages.aarch64-linux.git.tests.buildbot-integration.meta.platforms
[ "x86_64-linux" "aarch64-linux" ... ] # <- no darwin

$ nix eval .#legacyPackages.aarch64-darwin.git.tests.buildbot-integration.meta.platforms
error: flake 'git+file:///Users/ihrachyshka/src/nixpkgs' does not provide attribute 'packages.aarch64-darwin.legacyPackages.aarch64-darwin.git.tests.buildbot-integration.meta.platforms', 'legacyPackages.aarch64-darwin.legacyPackages.aarch64-darwin.git.tests.buildbot-integration.meta.platforms' or 'legacyPackages.aarch64-darwin.git.tests.buildbot-integration.meta.platforms'
```
This change should be zero rebuilds because it only shrinks the number of tests
marked as available on Darwin.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553474
base-commit: 1f29b509927b0c35c486e2d1b7a8ace051827e26
