From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak: not reproducible
Date: Wed, 24 Sep 2025 22:37:16 +0000
Message-ID: <445902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445902
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

-  Unstable (25.11)

### Describe the bug

Keycloak has an optimisation phase and the JAR files it produces have dates in them. This makes it so that the Keycloak derivation as a whole is not reproducible.

### Steps to reproduce

```
nix-build -A keycloak --check
```

```
checking outputs of '/nix/store/k67j4vablsm2is8s7qky8fmmpy9karpm-keycloak-26.3.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ivvzvzdq5ryg3nqr40qv02zsssc3gvs2-source
source root is source
Running phase: patchPhase
applying patch /nix/store/zl685r71wzm7l0apbdbnk03y92zj5qwh-config_vars.patch
patching file bin/kc.sh
Hunk #1 succeeded at 34 with fuzz 2 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
patching script interpreter paths in bin/kc.sh
bin/kc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
WARNING: Usage of the default value for the db option in the production profile is deprecated. Please explicitly set the db instead.
Updating the configuration and installing your custom providers, if any. Please wait.
2025-09-24 22:35:25,659 INFO  [io.quarkus.deployment.QuarkusAugmentor] (main) Quarkus augmentation completed in 2800ms
Server configuration updated and persisted. Run the following command to review the configuration:

        kc.sh show-config

Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4
checking for references to /build/ in /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4...
patching script interpreter paths in /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4
/nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/bin/kcreg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/bin/federation-sssd-setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/bin/kcadm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/lib /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/bin
error: derivation '/nix/store/k67j4vablsm2is8s7qky8fmmpy9karpm-keycloak-26.3.4.drv' may not be deterministic: output '/nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4' differs
```

### Expected behaviour

I can reproduce Keycloak bit for bit

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445902
