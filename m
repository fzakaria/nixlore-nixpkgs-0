From: "Senf-code" <Senf-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: codex 0.167.0 (aws-lc-sys cannot find system AWS-LC)
Date: Sun, 08 Nov 2026 21:23:48 +0000
Message-ID: <585124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585124
X-GitHub-Login: Senf-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. On x86_64-linux, use a nixpkgs revision containing codex-0.167.0 in a NixOS flake.
2. Include pkgs.codex in the NixOS configuration (for example, in environment.systemPackages).
3. Run `sudo nixos-rebuild switch --flake <flake-path>#nixos` (replace the path and configuration name as appropriate).
4. Observe the Cargo build failure in aws-lc-sys-0.45.0.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/352870174

### Relevant log output
```console
error: Cannot build 'codex-0.167.0.drv'.
Reason: builder failed with exit code 101.

cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.

cargo:warning=Ignoring candidate AWS-LC at /nix/store/...-openssl-3.5.9-dev:
Failed to read .../include/openssl/base.h:
No such file or directory (os error 2)

thread 'main' panicked at:
aws-lc-sys-0.45.0/builder/main.rs:767:9:

AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.

Set AWS_LC_SYS_SYSTEM_DIR to point at an install,
provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM
to build from source.
```
### Additional context

Building codex-0.167.0 fails during a NixOS system rebuild using flakes and prevents the system configuration from being built.

Expected behavior: Codex should build successfully using a compatible AWS-LC installation or an appropriate source-build configuration.

Actual behavior: aws-lc-sys-0.45.0 rejects the available OpenSSL installation and aborts because AWS_LC_SYS_USE_SYSTEM=1. This may be related to the package build environment; the root cause has not been confirmed.

Workaround: using Codex from a separate nixpkgs-stable flake input instead of the affected package.

The log excerpt above has abbreviated store paths. The full local build log can be obtained with:
```bash
nix log /nix/store/kilr7m19nh42vyiwgp3vsgmw466v41f3-codex-0.167.0.drv
```
Hydra build https://hydra.nixos.org/build/352870174 is for codex-0.167.0 on x86_64-linux in nixpkgs:unstable and is currently queued ("Scheduled to be built"). Reproduction on Hydra is therefore not yet confirmed. The exact affected nixpkgs revision has not yet been provided.

Related reports / tracking (different packages, same AWS-LC discovery error):
- https://github.com/NixOS/nixpkgs/issues/584995 (clash-verge-rev; aws-lc-sys-0.46.0)
- https://github.com/NixOS/nixpkgs/issues/570938 (tracking vendored AWS-LC in Rust crates)

The clash-verge-rev report has a package-specific fix proposed in https://github.com/NixOS/nixpkgs/pull/585002; applicability to codex has not been confirmed.

### System metadata
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`
```
Configuration: Flakes. The affected nixpkgs input revision from flake.lock has not yet been provided; the running system version above may refer to a different revision.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585124
