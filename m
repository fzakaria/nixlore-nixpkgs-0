From: "oneorseveralcats" <oneorseveralcats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.aria2p (darwin)
Date: Thu, 26 Mar 2026 05:06:51 +0000
Message-ID: <503595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503595
X-GitHub-Login: oneorseveralcats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I don't have a Mac, it's just errors from the Nix Community build server. It should be attempting to install the unmodified `python3Packages.aria2p` package.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Refusing to evaluate package 'python3.13-aria2p-0.12.1' in /nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source/pkgs/development/python-modules/aria2p/default.nix:88 because it is not available on the requested hostPlatform:
 hostPlatform.system = "aarch64-darwin"
 package.meta.platforms = [
   "aarch64-linux"
   "armv5tel-linux"
   "armv6l-linux"
   "armv6l-linux"
   "armv7a-linux"
   "armv7l-linux"
   "i686-linux"
   "loongarch64-linux"
   "m68k-linux"
   "microblaze-linux"
   "microblazeel-linux"
   "mips-linux"
   "mips64-linux"
   "mips64el-linux"
   "mipsel-linux"
   "powerpc-linux"
   "powerpc64-linux"
   "powerpc64le-linux"
   "riscv32-linux"
   "riscv64-linux"
   "s390-linux"
   "s390x-linux"
   "x86_64-linux"
   "x86_64-darwin"
   "aarch64-darwin"
   "aarch64-windows"
   "x86_64-windows"
   "i686-windows"
   "i686-freebsd"
   "x86_64-freebsd"
   "aarch64-freebsd"
 ]
 package.meta.badPlatforms = [
   {
     kernel = {
       families = {
         darwin = {
           _type = "exec-format";
           name = "darwin";
         };
       };
     };
   }
 ]
a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
  for a single invocation of the nix tools.
    $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
  Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
        then pass `--impure` in order to allow use of environment variables.
b) For `nixos-rebuild` you can set
 { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.
c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
 { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

### Additional context

Errors are given by the nix community build-server: 
https://buildbot.nix-community.org/#/builders/6245/builds/424/steps/1/logs/nix_error

From the logs it seems like the package doesn't consider darwin-aarch64 as a supported platform even thought it is in the list of supported platforms.

### System metadata

Don't have access to the hardware.

### Notify maintainers

@k0ral 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503595
