From: "ebillur" <ebillur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bintools-wrapper
Date: Fri, 03 Apr 2026 12:41:54 +0000
Message-ID: <506295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506295
X-GitHub-Login: ebillur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

### Steps to reproduce

1. Create `repro.nix`:
```nix
let
  pkgs = import <nixpkgs> {
    crossSystem = { config = "aarch64-linux"; };  // also for armv6l-unknown-linux-musleabihf
  };
in pkgs.runCommand "tinyxxd-repro" {
  buildInputs = [ pkgs.stdenv.cc ];
} ''
  echo "int main() { return 0; }" > main.c
  ${pkgs.bintools}/bin/ld -r -b binary main.c -o main.o
  touch $out
```
2. Run:
```nix
nix build --impure --expr 'import ./repro.nix'
```
3. The build fails with:
```nix
[emrah@lenovo-nix:~/rp1]$ nix build -f default.nix 
error: Cannot build '/nix/store/vldnns9wp0jqzkm83npjczdlfg7rw242-tinyxxd-repro.drv'.
       Reason: builder failed with exit code 126.
       Output paths:
         /nix/store/vbmb5ar8ccmrmdapj9zvxxpfzkwd9388-tinyxxd-repro
       Last 2 log lines:
       > /nix/store/xb46md03zh2bl0r35kkiyss0678d2adx-binutils-wrapper-2.44/bin/ld: line 210: /nix/store/yzpqrr7a93d9kyz9akjcmd7aa9mwqw3h-coreutils-aarch64-linux-9.10/bin/realpath: cannot execute binary file: Exec format error
       > /nix/store/xb46md03zh2bl0r35kkiyss0678d2adx-binutils-wrapper-2.44/bin/ld: line 288: /nix/store/4bv102fsk7izl718g1765ac2z4izpnip-binutils-aarch64-linux-2.44/bin/ld: cannot execute binary file: Exec format error
       For full logs, run:
         nix log /nix/store/vldnns9wp0jqzkm83npjczdlfg7rw242-tinyxxd-repro.drv
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[emrah@lenovo-nix:~/rp1]$ nix build -f default.nix 
error: Cannot build '/nix/store/vldnns9wp0jqzkm83npjczdlfg7rw242-tinyxxd-repro.drv'.
       Reason: builder failed with exit code 126.
       Output paths:
         /nix/store/vbmb5ar8ccmrmdapj9zvxxpfzkwd9388-tinyxxd-repro
       Last 2 log lines:
       > /nix/store/xb46md03zh2bl0r35kkiyss0678d2adx-binutils-wrapper-2.44/bin/ld: line 210: /nix/store/yzpqrr7a93d9kyz9akjcmd7aa9mwqw3h-coreutils-aarch64-linux-9.10/bin/realpath: cannot execute binary file: Exec format error
       > /nix/store/xb46md03zh2bl0r35kkiyss0678d2adx-binutils-wrapper-2.44/bin/ld: line 288: /nix/store/4bv102fsk7izl718g1765ac2z4izpnip-binutils-aarch64-linux-2.44/bin/ld: cannot execute binary file: Exec format error
       For full logs, run:
         nix log /nix/store/vldnns9wp0jqzkm83npjczdlfg7rw242-tinyxxd-repro.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@NixOS/nixpkgs-maintainers
@NixOS/toolchain-maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506295
