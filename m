From: "chr-sa" <chr-sa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: fails to install on aarch64-darwin due to kdePackages.extra-cmake-modules
Date: Thu, 14 May 2026 17:12:31 +0000
Message-ID: <520152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520152
X-GitHub-Login: chr-sa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It seems like the issue is b552083 changing `extra-cmake-modules` to `kdePackages.extra-cmake-modules`

### Steps to reproduce

This fails:
`nix shell github:NixOS/nixpkgs/b55208305dc143fe991c10444ca3d7cfa5a9adb7#prismlauncher`

while the parent commit works:
`nix shell github:NixOS/nixpkgs/60efda90eb9aaeda3ef377c6775b37f01e0cadff#prismlauncher`

### Expected behaviour

`prismlauncher`installs correctly

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'prismlauncher-11.0.2'
         whose name attribute is located at «github:NixOS/nixpkgs/da5ad661ba4e5ef59ba743f0d112cbc30e474f32»/pkgs/stdenv/generic/make-derivation.nix:618:11

       … while evaluating attribute 'paths' of derivation 'prismlauncher-11.0.2'
         at «github:NixOS/nixpkgs/da5ad661ba4e5ef59ba743f0d112cbc30e474f32»/pkgs/build-support/trivial-builders/default.nix:559:9:
          558|         ];
          559|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |         ^
          560|         buildCommand = ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'extra-cmake-modules-6.26.0' in /nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source/pkgs/kde/frameworks/extra-cmake-modules/default.nix:6 because it is not available on the requested hostPlatform:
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
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Minion3665 @Scrumplex @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520152
