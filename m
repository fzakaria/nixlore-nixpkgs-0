From: "svenihoney" <svenihoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.containers: generated registries.conf uses deprecated v1 format, incompatible with Buildah 1.44
Date: Mon, 13 Jul 2026 10:10:49 +0000
Message-ID: <541378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541378
X-GitHub-Login: svenihoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The NixOS `virtualisation.containers` module currently generates `/etc/containers/registries.conf` in the legacy v1 format:

```toml
[registries.search]
registries = ["docker.io", "quay.io"]

[registries.insecure]
registries = []

[registries.block]
registries = []
```

Recent versions of Buildah (tested with Buildah 1.44.0 from nixos-unstable) reject this configuration:

```
Error: loading registries configuration "/etc/containers/registries.conf":
registries.conf must be in v2 format but is in v1
```

This prevents Buildah operations such as `buildah build` from running on a default NixOS container configuration.

### Steps to reproduce

Configuration:
```
{
  virtualisation.containers.enable = true;

  environment.systemPackages = [
    pkgs.buildah
  ];
}
```
Rebuild the system:
```
sudo nixos-rebuild switch
```
Run:
```
buildah build -t test .
```
with a Dockerfile

### Expected behaviour

Buildah starts the build using the generated container configuration.

### Screenshots

_No response_

### Relevant log output

```console
Buildah starts the build using the generated container configuration.
```

### Additional context

The current NixOS module (nixos/modules/virtualisation/containers.nix) generates the configuration using the old registry structure:
```
{
  registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
}
```
which results in:
```
[registries.search]
registries = [...]
```
However, current containers/image consumers expect the v2 format, for example:
```
unqualified-search-registries = ["docker.io", "quay.io"]
```
The generated configuration should be updated to the current format, while ideally preserving compatibility with existing NixOS options.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/frr8w4bfrg75pg3kxrwgd4y7ak0x4skh-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541378
