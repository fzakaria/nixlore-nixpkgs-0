From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keycloak: cache unfriendly because output includes configuration file
Date: Tue, 23 Sep 2025 23:45:05 +0000
Message-ID: <445665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445665
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Keycloak configuration is currently quite cache unfriendly. I run a lot of Keycloak instances in AWS and each time I deploy a new instance or change the configuration, I have to upload the full Keycloak output of 200MB.

### Steps to reproduce
```nix
{ pkgs }:
{
  cached-keycloak = pkgs.keycloak;
  uncached-keycloak = pkgs.keycloak.override { confFile = pkgs.emptyFile; };
}
```
```
$ du -hls $(nix-build --arg pkgs 'import <nixpkgs> { }' example.nix)
158M	/nix/store/8f31chs2lpg9lg68b32p6zdgni30vw2q-keycloak-26.1.4
158M	/nix/store/36riik143wljai9y55bvvbjddncb46hf-keycloak-26.1.4
```
### Expected behaviour

I don't have to copy a large output when I change a configuration file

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445665
