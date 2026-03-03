From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nextflow: fix NXF_OPTS wrapper to expand $USER at runtime
Date: Tue, 03 Mar 2026 08:30:59 +0000
Message-ID: <496139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496139
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #491970
Related: #192396

The current wrapper uses `makeWrapper --set NXF_OPTS` to pass `-Duser.name` to the JVM.
However, `--set` internally applies `${value@Q}` quoting, which single-quotes the value
and prevents `$USER` from expanding at runtime:
```bash
# current wrapper output (upstream master)
export NXF_OPTS='-Duser.name=${USER}'

JVM receives the literal string ${USER} as user.name, which breaks any functionality
relying on System.getProperty("user.name") (e.g. job submission on HPC schedulers).

This PR replaces --set NXF_OPTS with --run 'export NXF_OPTS=...' so that $USER
expands at runtime. It also preserves any user-defined NXF_OPTS:

# patched wrapper output
export NXF_OPTS="-Duser.name=$USER${NXF_OPTS:+ $NXF_OPTS}"
```
cc @apraga @rollf

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/496139
base-commit: 109d6c9890d652ab25ecb9759493bc9921111862
