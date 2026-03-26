From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/rancher: add extraContainerdSettings option & fix list merging
Date: Thu, 26 Mar 2026 05:57:20 +0000
Message-ID: <503608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503608
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR makes two improvements to the NixOS rancher (k3s/rke2) modules:

### 1. Fix warnings/assertions being silently dropped

`lib.recursiveUpdate` overwrites lists instead of merging them, causing base module `warnings` and `assertions` to be silently dropped by `k3s.nix` and `rke2.nix`. This replaces it with `lib.mkMerge` which properly concatenates lists through the NixOS module system.

### 2. Add `extraContainerdSettings` option

Adds a structured alternative to `containerdConfigTemplate` that accepts Nix attribute sets and generates TOML containerd config. The base template directive (`{{ template "base" . }}`) is automatically included. This option is mutually exclusive with the existing `containerdConfigTemplate` string option.

Example usage:
```nix
services.k3s.extraContainerdSettings = {
  plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom" = {
    runtime_type = "io.containerd.runc.v2";
  };
  plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom".options = {
    BinaryName = "/path/to/custom-container-runtime";
  };
};
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] — added `nixos/tests/rancher/extra-containerd-settings.nix`
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503608
base-commit: 50e6e147d704e1f510c85093b548fd8d7301f7f7
