From: "ExplorerRay" <ExplorerRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apptainer: run container meets unknown userid
Date: Tue, 29 Jul 2025 08:54:31 +0000
Message-ID: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302
X-GitHub-Login: ExplorerRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

As a user managed by LDAP which uses sssd to auth (UID is not present in `/etc/passwd`).

```bash
$ apptainer run lolcow_latest.sif
INFO:    gocryptfs not found, will not be able to use gocryptfs
FATAL:   user: unknown userid {UID}
```

### Steps to reproduce

`container.nix`
```
{ pkgs }:

pkgs.buildEnv {
  name = "container";
  paths = [
    pkgs.apptainer
    pkgs.sssd
  ];
}
```
`flake.nix`
```
{
  description = "Declarative profile with specific packages";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      container = import ./container.nix { inherit pkgs; };
    in {
      packages.${system} = {
        inherit container;
      };
    };
}
```
Run `nix build .#container --extra-experimental-features 'nix-command flakes' -o /nix/var/nix/profiles/container` to install.

Then, prepend PATH `/nix/var/nix/profiles/container/bin` and LD_LIBRARY_PATH `/nix/var/nix/profiles/container/lib`

Running `apptainer pull docker://ghcr.io/apptainer/lolcow` works fine while `apptainer run lolcow_latest.sif` fails.

### Expected behaviour

`apptainer run lolcow_latest.sif` gets my userid and runs correctly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-37-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v201kj1m7cy6czzbvb3gy708w1c0ss48-nixpkgs/nixpkgs`

### Notify maintainers

@jbedo @ShamrockLee 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429302
