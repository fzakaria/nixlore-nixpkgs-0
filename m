From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pwvucontrol
Date: Wed, 04 Nov 2026 06:36:11 +0000
Message-ID: <583018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583018
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Check out nixpkgs f5c082a40f7571c266e74e80ae2e68aadd8a9fc7
- Try to build `pwvucontrol` without the cache

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/351679339

### Relevant log output

```console
> nix build .#pwvucontrol --keep-failed
warning: Git tree '/home/nixer/nixos' is dirty
note: keeping build directory "/nix/var/nix/builds/nix-21004-4081602271/build"
error: hash mismatch in fixed-output derivation '/nix/store/mkj3kfdhwq0skd3jzf4pfc59rmakcjaa-source.drv':
         specified: sha256-Y5O/KkYYNDysZ3H0vk0qj2DOkmx/Z4vJELr9oydxpt8=
            got:    sha256-azIFZx4CVQWuVjSP13WojFqNCQNMBTXTcvlla9NHjU8=
error: Cannot build '/nix/store/zivr9xj6a2xx3l9jkx1rhm0i3m430qry-pwvucontrol-0.5.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1hx8lqx13p5py202zi6q3xxg1hgg0fvs-pwvucontrol-0.5.3
```

### Additional context

I have previously received a similarly random hash mismatch in #581100 . Due to that I suspect that it might be my client that is the problem. To double-check, I downloaded pwvucontrol's release asset through Tor Browser, and it matches perfectly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

The nixpkgs revision shown here is not the one I'm trying to build on, as I got hit with this failure while updating.

### Notify maintainers

@Guanran928 @JohnTitor @ilkecan 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583018
