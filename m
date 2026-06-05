From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: amphetype
Date: Fri, 05 Jun 2026 20:42:10 +0000
Message-ID: <528569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528569
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

nix build on darwin

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Refusing to evaluate package 'qtwayland-5.15.18' in /nix/store/2marypp6nw3lpvfw8z5y6f0xbga5jgcl-source/pkgs/development/libraries/qt-5/qtModule.nix:110 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "i686-cygwin"
           "x86_64-cygwin"
           "x86_64-darwin"
           "aarch64-darwin"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
           "x86_64-solaris"
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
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
           "aarch64-netbsd"
           "armv6l-netbsd"
           "armv7a-netbsd"
           "armv7l-netbsd"
           "i686-netbsd"
           "m68k-netbsd"
           "mipsel-netbsd"
           "powerpc-netbsd"
           "riscv32-netbsd"
           "riscv64-netbsd"
           "x86_64-netbsd"
           "i686-openbsd"
           "x86_64-openbsd"
           "x86_64-redox"
         ]
         package.meta.badPlatforms = [
           "x86_64-darwin"
           "aarch64-darwin"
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


       note: trace involved the following derivations:
       derivation 'darwin-system-26.05.56c666e'
       derivation 'activation-xored'
       derivation 'home-manager-generation'
       derivation 'activation-script'
       derivation 'home-manager-fonts'
       derivation 'amphetype-1.0.0'
┏━ 1 Errors:
 ⋮
┃            "mips64-linux"
┃            "mips64el-linux"
┃            "mipsel-linux"
┃            "powerpc-linux"
┃            "powerpc64-linux"
┃            "powerpc64le-linux"
┃            "riscv32-linux"
┃            "riscv64-linux"
┃            "s390-linux"
┃            "s390x-linux"
┃            "x86_64-linux"
┃            "aarch64-netbsd"
┃            "armv6l-netbsd"
┃            "armv7a-netbsd"
┃            "armv7l-netbsd"
┃            "i686-netbsd"
┃            "m68k-netbsd"
┃            "mipsel-netbsd"
┃            "powerpc-netbsd"
┃            "riscv32-netbsd"
┃            "riscv64-netbsd"
┃            "x86_64-netbsd"
┃            "i686-openbsd"
┃            "x86_64-openbsd"
┃            "x86_64-redox"
┃          ]
┃          package.meta.badPlatforms = [
┃            "x86_64-darwin"
┃            "aarch64-darwin"
┃          ]
┃
┃        a) To temporarily allow packages that are unsupported for this system, you can…
┃           for a single invocation of the nix tools.
┃
┃             $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
┃
┃           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
┃                 then pass `--impure` in order to allow use of environment variables.
┃
┃        b) For `nixos-rebuild` you can set
┃          { nixpkgs.config.allowUnsupportedSystem = true; }
┃        in configuration.nix to override this.
┃
┃        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
┃          { allowUnsupportedSystem = true; }
┃        to ~/.config/nixpkgs/config.nix.
┃
┃
┃        note: trace involved the following derivations:
┃        derivation 'darwin-system-26.05.56c666e'
┃        derivation 'activation-xored'
┃        derivation 'home-manager-generation'
┃        derivation 'activation-script'
┃        derivation 'home-manager-fonts'
┃        derivation 'amphetype-1.0.0'
```

### Additional context

This is most likely on QT's end, but as the author says this should work on macOS here I am.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/528569
