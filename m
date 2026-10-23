From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] delve: fix cross compilation
Date: Fri, 23 Oct 2026 18:29:41 +0000
Message-ID: <577974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577974
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing derivation fails cross compilation with
```
> Running phase: unpackPhase
       > unpacking source archive /nix/store/57a4bs3q5vmh7ya417sfyk0rkfs97v5a-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/y24kf8avx79d2h5i06635wi44f0ad3w1-disable-fortify.diff
       > patching file cmd/dlv/main.go
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/dlv
       > buildPhase completed in 40 seconds
       > Running phase: installPhase
       > /nix/store/d9f87mfm1q2zkb0qwirkqx3m1vv9mpl1-stdenv-linux/setup: line 268: /nix/store/y3h150camydh1jmqj0y1ymh2sdxw3iz7-delve-aarch64-unknown-linux-gnu-1.27.2/bin/dlv: cannot execute binary file: Exec format error
       > /nix/store/d9f87mfm1q2zkb0qwirkqx3m1vv9mpl1-stdenv-linux/setup: line 268: /nix/store/y3h150camydh1jmqj0y1ymh2sdxw3iz7-delve-aarch64-unknown-linux-gnu-1.27.2/bin/dlv: cannot execute binary file: Exec format error
       > /nix/store/d9f87mfm1q2zkb0qwirkqx3m1vv9mpl1-stdenv-linux/setup: line 268: /nix/store/y3h150camydh1jmqj0y1ymh2sdxw3iz7-delve-aarch64-unknown-linux-gnu-1.27.2/bin/dlv: cannot execute binary file: Exec format error
       > ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/y3h150camydh1jmqj0y1ymh2sdxw3iz7-delve-aarch64-unknown-linux-gnu-1.27.2/share/bash-completion/completions/dlv.bash' does not exist or has zero size
       For full logs, run:
         nix log /nix/store/l1qm1ihp15gwywj7vnl53hnhib0g3np0-delve-aarch64-unknown-linux-gnu-1.27.2.drv
```
This is due to the fact that it is trying to invoke the host executable on the build target. The solution is to use the buildPackages version when cross compiling and the out executable while building natively.

After this change `nix build .#pkgsCross.aarch64-multiplatform.delve` completes successfully and the shell completions are populated successfully:
```
tree result/share
result/share
├── bash-completion
│   └── completions
│       └── dlv.bash
├── fish
│   └── vendor_completions.d
│       └── dlv.fish
└── zsh
    └── site-functions
        └── _dlv

7 directories, 3 files
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577974
base-commit: 216591c3cca8800962fd3f50b8d83072742c2c23
