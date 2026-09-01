From: "JeffResc" <JeffResc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atmos: fails to build on aarch64-darwin with 1Password SDK dependency
Date: Tue, 01 Sep 2026 14:31:16 +0000
Message-ID: <558825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558825
X-GitHub-Login: JeffResc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11)

## Describe the bug

`atmos` fails to build on `aarch64-darwin` from nixpkgs revision `e8be7818e19ada32105a8af937a6a473b38167ca`.

The build fails during `buildPhase` because Go cannot resolve `github.com/1password/onepassword-sdk-go` while `-mod=vendor` is active.

The same nixpkgs revision succeeds on `x86_64-linux`.

## Steps to reproduce

1. On an `aarch64-darwin` system, run:

```console
$ nix build --no-link github:NixOS/nixpkgs/e8be7818e19ada32105a8af937a6a473b38167ca#atmos
```

2. Observe that the build fails during `buildPhase`.

## Expected behaviour

`atmos` should build successfully on `aarch64-darwin`.

## Screenshots

Not applicable.

## Relevant log output

```console
$ nix build --no-link github:NixOS/nixpkgs/e8be7818e19ada32105a8af937a6a473b38167ca#atmos
this derivation will be built:
  /nix/store/w4bcw1wcwwymiygc1s8xrjblxwn2gcmb-atmos-1.226.0.drv
this path will be fetched (1.4 KiB download, 3.7 KiB unpacked):
  /nix/store/6g32sm8nq3b0vk2bq2sbw6b2qgha9s95-version-check-hook
copying path '/nix/store/6g32sm8nq3b0vk2bq2sbw6b2qgha9s95-version-check-hook' from 'https://cache.nixos.org'...
building '/nix/store/w4bcw1wcwwymiygc1s8xrjblxwn2gcmb-atmos-1.226.0.drv'...
error: Cannot build '/nix/store/w4bcw1wcwwymiygc1s8xrjblxwn2gcmb-atmos-1.226.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/acy52if86irklh695gf5q3vsbcki2bks-atmos-1.226.0
       Last 10 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0iwsqgj2ys4n883qij85jydy12prcnd5-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > pkg/store/providers/onepassword_client.go:11:2: cannot find module providing package github.com/1password/onepassword-sdk-go: import lookup disabled by -mod=vendor
```

## Additional context

The dependency is present in the generated Go vendor tree, but it is stored under Nix's case-collision path:

```text
github.com/1password~nix~case~hack~1/onepassword-sdk-go
```

The Atmos source imports:

```go
github.com/1password/onepassword-sdk-go
```

This appears to be caused by the package vendoring both of these module paths:

```text
github.com/1Password/connect-sdk-go
github.com/1password/onepassword-sdk-go
```

A local package override with `proxyVendor = true` fixes the build on `aarch64-darwin`:

```nix
proxyVendor = true;
vendorHash = "sha256-LuWGOiLPLwPuRNmg6rXRnk0O37i8glgq+xf28wKSoVo=";
```

I verified that this override builds successfully on `aarch64-darwin`.

The same nixpkgs revision succeeds on `x86_64-linux`:

```console
$ uname -m
x86_64

$ nix --version
nix (Nix) 2.34.8

$ nix build --no-link github:NixOS/nixpkgs/e8be7818e19ada32105a8af937a6a473b38167ca#atmos
copying path '/nix/store/2i147h3bapls3zphym9rx940lz43phqx-atmos-1.226.0' from 'https://cache.nixos.org'...
```

Hydra's latest `nixpkgs:unstable:atmos.aarch64-darwin` build is successful, but it is still `atmos-1.220.0`, not the affected `atmos-1.226.0`.

Hydra build: https://hydra.nixos.org/build/340211795

## System metadata

```text
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.8) 2.34.8`
 - nixpkgs: `/nix/store/rd49sb5is1wap50ifnlm5amjpabwbdk1-source`
```

## Notify maintainers

@nevivurn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

## I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558825
