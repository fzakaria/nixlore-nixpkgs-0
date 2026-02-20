From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.installer.switchToByAttr and nixosTests.installer.switchFromByAttrToFlake
Date: Fri, 20 Feb 2026 16:11:15 +0000
Message-ID: <492510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492510
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

The current nixos-unstable is 0182a361324364ae3f436a63005877674cf45efb, so:

- `nix build github:NixOS/nixpkgs/0182a361324364ae3f436a63005877674cf45efb#legacyPackages.x86_64-linux.nixosTests.installer.switchToByAttr`
- `nix build github:NixOS/nixpkgs/0182a361324364ae3f436a63005877674cf45efb#legacyPackages.x86_64-linux.nixosTests.installer.switchFromByAttrToFlake`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321959060

### Relevant log output
```console
subtest: builtins.nixPath is now empty
target: must succeed: 
    [[ "[ ]" == "$(nix-instantiate builtins.nixPath --eval --expr)" ]]
  
target: output: 
!!! Test "builtins.nixPath is now empty" failed with error: "command `
    [[ "[ ]" == "$(nix-instantiate builtins.nixPath --eval --expr)" ]]
  ` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 207, in <module>
!!!     target.succeed("""
!!! 
!!! RequestedAssertionFailed: command `
!!!     [[ "[ ]" == "$(nix-instantiate builtins.nixPath --eval --expr)" ]]
!!!   ` failed (exit code 1)
```
### Additional context

Based on some preliminary digging, I suspect the culprit is 9a94e073bfc38ad5dcb1d5f35e9c6fbb3886ead4 in #343655.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

Nix maintainers: @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium

I couldn't find any maintainers for the nixos-installer package or the installation modules...

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492510
