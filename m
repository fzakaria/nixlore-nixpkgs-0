From: "andreacfromtheapp" <andreacfromtheapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uutils-diffutils
Date: Wed, 18 Nov 2026 07:55:16 +0000
Message-ID: <589802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589802
X-GitHub-Login: andreacfromtheapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1 -  nix flake update --flake /etc/nix-darwin
2 - sudo darwin-rebuild switch --flake /etc/nix-darwin#Dilwen

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/search?query=uutils-diffutils

### Relevant log output

```console
❯ sudo darwin-rebuild switch --flake /etc/nix-darwin#Dilwen
building the system configuration...
warning: Git tree '/private/etc/nix-darwin' is dirty
error: Cannot build '/nix/store/zma9yrgshha44v5x1gayjg65gwcfc87p-uutils-diffutils-0.6.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/k6cf2f4mwf1jbmbdmjlg2k8r2cakqv6c-uutils-diffutils-0.6.0
       Last 25 log lines:
       > 'gpatch' validation failed in earlier thread/test: `gpatch --version` failed: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >
       > ---- normal_diff::tests::test_permutations_reverse stdout ----
       >
       > thread 'normal_diff::tests::test_permutations_reverse' (1868918) panicked at src/utils.rs:163:18:
       > `gpatch --version` failed: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > thread 'normal_diff::tests::test_permutations_reverse' (1868918) panicked at src/utils.rs:121:32:
       > 'gpatch' validation failed in earlier thread/test: `gpatch --version` failed: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >
       >
       > failures:
       >     context_diff::tests::test_permutations
       >     context_diff::tests::test_permutations_empty_lines
       >     context_diff::tests::test_permutations_missing_lines
       >     context_diff::tests::test_permutations_reverse
       >     normal_diff::tests::test_permutations
       >     normal_diff::tests::test_permutations_empty_lines
       >     normal_diff::tests::test_permutations_missing_line_ending
       >     normal_diff::tests::test_permutations_reverse
       >
       > test result: FAILED(B. 116 passed; 8 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/zma9yrgshha44v5x1gayjg65gwcfc87p-uutils-diffutils-0.6.0.drv
error: Cannot build '/nix/store/ha65f1d2cycdbdfaqqpfpmhmjqcr6ccj-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ydvm49y4yi6fjlkqmys81p0y93fh60rw-home-manager-applications
error: Cannot build '/nix/store/6glnh9mib0pdhdirds3i5x98kxcjzhly-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x6dkx9r56zdpwk38zba4646qzfnama40-home-manager-fonts
error: Cannot build '/nix/store/8raj4cv0bw0ad0yqf7ip83cxdrca0km2-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n84bn5zmaj8a378r3p2wvyajhblpgqx9-home-manager-path
error: Cannot build '/nix/store/1y9wj32p4zdlr3cdgkybkyr2qbz7hagd-uutils-diffutils-0.6.0-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lbqfrcqf9asdrwrx20xb1biadszwqrp2-uutils-diffutils-0.6.0-fish-completions
error: Cannot build '/nix/store/rv9hmxvrqnvyk74wg155v7pvzghqcwq6-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d0d0p1kjbr5b68f39jxgh1m1mpcwfydi-home-manager-generation
error: Cannot build '/nix/store/2vsa5qxwh8aiwgxjvsiwv5mjnjsn0ajr-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/irjry74p280bkqj2c3p997qyjpma1ai6-user-environment
error: Cannot build '/nix/store/7f2pzkphs8rmzisbz7b2bdzqj5q546l0-activation-andreacfromtheapp.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zc0ajcp4kdyh5x708lhlfgi2mbx0pbha-activation-andreacfromtheapp
error: Cannot build '/nix/store/2mzcp2wdz4imvccq46w2722lkcgckqii-darwin-system-26.11.ff0e21a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4a7ihns282wm64q9vxkji0vc435lwr47-darwin-system-26.11.ff0e21a
```

### Additional context

I use Nix Darwin with Nix Homebrew on macOS 26.7.3 ; installed with https://github.com/NixOS/nix-installer .

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/cm5m4hjjh37s6z82rwa0vhkbcga3m8bq-source`

### Notify maintainers

@Defelo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589802
