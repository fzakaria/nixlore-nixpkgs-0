From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Darktable
Date: Tue, 22 Jul 2025 12:56:53 +0000
Message-ID: <427439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427439
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I just did a `nix flake update` on my system (nixos-unstable) and Darktable does not build anymore.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303189642

### Relevant log output

```console
$ nixos-rebuild build --flake .
building the system configuration...
warning: Git tree '/home/h/projects/dotfiles-supimpas' is dirty
error: builder for '/nix/store/pp002y0f9k6mvy4v8prhvzvzc4rr4prk-darktable-5.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >   Imported target "avif" includes non-existent path
       >
       >     "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"
       >
       >   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
       >
       >   * The path was deleted, renamed, or moved to another location.
       >
       >   * An install or uninstall procedure did not complete successfully.
       >
       >   * The installation package was faulty and references files it does not
       >   provide.
       >
       >
       >
       > -- Generating done (7.2s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_USERMANUAL
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/pp002y0f9k6mvy4v8prhvzvzc4rr4prk-darktable-5.2.0.drv
error: 1 dependencies of derivation '/nix/store/ki82wvwgwdimnkf45ywx3n8bq4f0n5nc-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ki48skg8h1fg4z7wp8vkwmqs3fgyfns-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3jm1x9vb6269iwv6cqhdif35r9fiq7d0-nixos-system-L14-25.11.20250719.c87b95e.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."L14".config.system.build.toplevel'' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`
```

### Notify maintainers

@flosse @mrVanDalo @paperdigits @freyacodes 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427439
