From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sun, 14 Jun 2026 12:17:55 +0000
Message-ID: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
jetbrains.idea-oss: 2025.3.4 -> 2026.1.3
jetbrains.pycharm-oss: 2025.3.3 -> 2026.1.2
```
This migrates the idea-oss and pycharm-oss build to use Bazel. This is what upstream uses right now, and the old build process doesn't work anymore for pycharm-oss.

Some notes:

- The original unsquashed commits and conversation can be found in the original PR: https://github.com/NixOS/nixpkgs/pull/506152 - This is a cleaned up version of that
- There are some changes by @boltzmannrain to the Bazel 8 build process. There are still open TODOs and some of the changes probably should be applied to Bazel 9 as well.
- Hydra will not be able to build this, due to the size of the repo cache. Future work in Bazel's buildPackage is required for that
- We no longer fetch the maven artifacts, since Bazel takes care of preparing all that. However a few maven packages are still pulled by the jps installer even now. Those I just "hardcoded" into `build.nix`, hoping that JetBrains will eventually get rid of them
- The update script has also been updated and supports this new build system
- JetBrains master is on Bazel 9, so the next major version will probably update to that
- The JetBrains Bazel build calls bazel in a subprocess, even during fetch. This causes some headache, but apparently they've made some improvements to that on master, haven't looked too much into that yet.

I did some basic tests using PyCharm and all major functionality seems to work.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531637
base-commit: 1043b7502f636bfa30066de839b9775481bf7709
