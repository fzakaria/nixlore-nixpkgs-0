From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Espanso: [aarch64-darwin] Refusing to evaluate package 'extra-cmake-modules-6.26.0'
Date: Tue, 19 May 2026 01:43:19 +0000
Message-ID: <521783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521783
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to install pkgs.espanso with nix-darwin I get the following error, despite `aarch64-darwin` being listed as a support platform for this package.

```
       error: Refusing to evaluate package 'extra-cmake-modules-6.26.0' in /nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source/pkgs/kde/frameworks/extra-cmake-modules/default.nix:6 becauseit is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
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
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [ ]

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
┏━ 1 Errors:
 ⋮
┃            "x86_64-freebsd"
┃            "aarch64-freebsd"
┃          ]
┃          package.meta.badPlatforms = [ ]
┃
┃        a) To temporarily allow packages that are unsupported for this system, you can use a…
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
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 21:36:47 after 2s
Error:
   0: Failed to build Darwin configuration
   1: Command exited with status ExitStatus(Exited(1))
```

### Steps to reproduce

1. Install Nix-darwin
2. try to install pkgs.espanso from nixpkgs-unstable

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@kimat @n8henrie

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521783
