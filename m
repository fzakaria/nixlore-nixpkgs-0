From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.qxlsx
Date: Sun, 26 Oct 2025 14:21:48 +0000
Message-ID: <455876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455876
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

kdePackages.qxlsx is failing to build due to cmake errors. Affects both master and nixos-unstable branches.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
aly@pacifidlog ~ ❯❯❯ nix build github:nixos/nixpkgs/master#kdePackages.qxlsx
error: build of '/nix/store/kc58ay6dp8ianhil8kx9q6iwvhvmxs3v-qxlsx-1.5.0.drv' on 'ssh-ng://nixbuild@lilycove' failed: Cannot build '/nix/store/kc58ay6dp8ianhil8kx9q6iwvhvmxs3v-qxlsx-1.5.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/01k0gq27p729frxa112k3vrv2r9w5h1q-qxlsx-1.5.0
       Last 25 log lines:
       > -- Configuring done (1.2s)
       > CMake Error at CMakeLists.txt:167 (target_link_libraries):
       >   Target "QXlsx" links to:
       >
       >     Qt6::GuiPrivate
       >
       >   but the target was not found.  Possible reasons include:
       >
       >     * There is a typo in the target name.
       >     * A find_package call is missing for an IMPORTED target.
       >     * An ALIAS target is missing.
       >
       >
       >
       > -- Generating done (0.0s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_C_COMPILER
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/kc58ay6dp8ianhil8kx9q6iwvhvmxs3v-qxlsx-1.5.0.drv
error: Cannot build '/nix/store/kc58ay6dp8ianhil8kx9q6iwvhvmxs3v-qxlsx-1.5.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/01k0gq27p729frxa112k3vrv2r9w5h1q-qxlsx-1.5.0
```

### Additional context

_No response_

### System metadata

```
aly@pacifidlog ~ ❯❯❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`
```

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455876
