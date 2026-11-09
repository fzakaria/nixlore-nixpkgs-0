From: "bjorn" <bjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amp: fix build by using vendored libgit2
Date: Mon, 09 Nov 2026 13:33:36 +0000
Message-ID: <585462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585462
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`amp` fails to build since #537108 made `cargoSetupHook` export `LIBGIT2_NO_VENDOR=1`. amp 0.7.1 pins `libgit2-sys 0.16.1+1.7.1`, which only accepts libgit2 `>= 1.7.1, < 1.8.0`. `pkgs.libgit2` is 1.9.7, so the build script panics:
```
The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
```
This PR re-exports `LIBGIT2_NO_VENDOR=0` in `preBuild` so libgit2-sys falls back to its bundled libgit2, as it did before #537108. The rest of the system-library policy stays in place (no `dontCargoUseSystemLibs`). Setting `env.LIBGIT2_NO_VENDOR` is not enough, because the hook re-exports the variable in `preConfigure`. The PR also replaces the stale commented-out `env.LIBGIT2_NO_VENDOR` note.

Upstream's unreleased master already uses `libgit2-sys 0.18` (libgit2 1.9), so a future release should be able to drop this and use the system libgit2. The latest release is still 0.7.1 (2024-09).

Tracking: #570939 (`amp` is listed there).

Local workaround until this lands, e.g. in Home Manager:
```nix
programs.amp.package = pkgs.amp.overrideAttrs (old: {
  preBuild = (old.preBuild or "") + ''
    export LIBGIT2_NO_VENDOR=0
  '';
});
```
AI disclosure: Devin CLI (Claude Opus 5.5) diagnosed the failure, wrote the change and this description, and ran the builds and tests below. I reviewed the change and the results before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing details: confirmed that master fails with the error above. With the fix, the build passes, including checkPhase (229 tests). `amp` starts and shows its splash screen. `nixfmt` is clean, and `nixpkgs-review` built 1 package (`amp`).

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585462
base-commit: cd689a108085d2ca2b670f058535edeaaa723dc1
