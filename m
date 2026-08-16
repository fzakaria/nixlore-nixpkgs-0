From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 13:50:11 +0000
Message-ID: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various cleanups for the JetBrains IDEs.

- sorted parameters and inputs
- Moved the internal `libdbm` JetBrains package to by-name. This also means that the binary IDEs are now buildable without the source IDEs (so we could now drop them if we want to)
  - I also fixed it having a buildInput on the original `libdbusmenu` and using the fork instead, this required making sure the fork actually runs the whole installPhase instead of replacing it (otherwise the headers were missing).
- the `meta.teams` entries have been moved explicitly to the IDEs
- Exposed `jetbrains.mkJetBrainsProduct` and `jetbrains.mkJetBrainsSource`
- Removed `forceWayland` flag (has no use anymore)
- The common shared libs override has been converted into a hook exposed as `jetbrains.sharedLibsHook`
- The common PyCharm overrides have been moved to `pycharm`, with `pycharm-oss` using them via passthru.

This is in preparation to move the IDEs to by-name/, see #551369

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553326
base-commit: db48def77627d9149b72b0bd08c68063ad0bacc6
