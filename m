From: "eivarin" <eivarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bolt-launcher
Date: Thu, 14 Aug 2025 13:38:42 +0000
Message-ID: <433671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433671
X-GitHub-Login: eivarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Build the following derivation with the snippet from the current nixos-unstable source file for the package:
```
{ pkgs }:
let
  fetchFromGitHub = pkgs.fetchFromGitHub;
  stdenv = pkgs.stdenv;
in
stdenv.mkDerivation (finalAttrs: {
  name = "bolt";
  version = "0.19.0";
  src = fetchFromGitHub {
    owner = "AdamCake";
    repo = "bolt";
    tag = finalAttrs.version;
    fetchSubmodules = true;
    hash = "sha256-RTLlNB6eiesXZayC69hpnXQsAgmPuaJTC+18Q6KzAP0=";
  };
})
```


### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/305037338

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/b6is3ldfz9vy9rppb155n86f5w4qs24h-source.drv':
         specified: sha256-RTLlNB6eiesXZayC69hpnXQsAgmPuaJTC+18Q6KzAP0=
            got:    sha256-0ROwETpIa0j7gRhvLMFI9Sz2HEsAuUkQGg0jZef6o/g=
error: 1 dependencies of derivation '/nix/store/q6y2z0icr6cl5v1dpndr5wh2dx5q06mp-bolt.drv' failed to build
```

### Additional context

Has the hash changed for `0.19.0`? I also tried multiple recent commits from the source repo and none gave me the correct hash.
The hydra job is still pending but when trying to build this locally it errors out due to the github source hash.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250812.005433b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source`

### Notify maintainers

@nezia1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433671
