From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: marked supported on Darwin but dependency isn't
Date: Sun, 26 Apr 2026 18:31:17 +0000
Message-ID: <513758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513758
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

[Marked supported on Darwin at search.nixos.org](https://search.nixos.org/packages?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=github-desktop&show=github-desktop)

But in practice, the build fails on `aarch64-darwin`

`meta.platforms` is inherited from `pkgs.electron`: https://github.com/NixOS/nixpkgs/blob/a3854adcaf99548d2a7b3bb72710a0b7d100c63f/pkgs/by-name/gi/github-desktop/package.nix#L205

However, electron [seems to be Linux only]:https://github.com/NixOS/nixpkgs/blob/b44e340c49abc9184a9f4b4dbe65c8d4a76a3937/pkgs/development/tools/electron/common.nix#L314

### Steps to reproduce

Run `nix-build -A github-desktop --show-trace` at `nixpgs/master` and compare the result with NixOS Search info.

### Expected behaviour

a) Should be available on Darwin because the upstream app is supported
b) NixOS Search should reflect the actual scope of supported platforms to avoid confusion

### Screenshots

_No response_

### Relevant log output
```console
~/G/nixpkgs $ nix-build -A github-desktop --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'github-desktop-3.5.8'
         whose name attribute is located at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildInputs' of derivation 'github-desktop-3.5.8'
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:593:11:
          592|           depsHostHost = elemAt (elemAt dependencies 1) 0;
          593|           buildInputs = elemAt (elemAt dependencies 1) 1;
             |           ^
          594|           depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … in the condition of the assert statement
         at /Users/melizare/GitHub/nixpkgs/lib/customisation.nix:428:15:
          427|             outPath =
          428|               assert condition;
             |               ^
          429|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/check-meta.nix:685:9:
          684|         valid = "no";
          685|         handled = handle {
             |         ^
          686|           inherit attrs meta;

       … from call site
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/check-meta.nix:685:19:
          684|         valid = "no";
          685|         handled = handle {
             |                   ^
          686|           inherit attrs meta;

       … while calling 'handle'
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/check-meta.nix:626:5:
          625|   handle =
          626|     {
             |     ^
          627|       attrs,

       … while calling the 'seq' builtin
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/check-meta.nix:660:5:
          659|     # Give all warnings first, then error if any
          660|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          661|

       … while calling the 'throw' builtin
         at /Users/melizare/GitHub/nixpkgs/pkgs/stdenv/generic/check-meta.nix:648:13:
          647|           else
          648|             throw msg;
             |             ^
          649|

       error: Refusing to evaluate package 'gnome-keyring-48.0' in /Users/melizare/GitHub/nixpkgs/pkgs/by-name/gn/gnome-keyring/package.nix:120 because it is not available on the requested hostPlatform:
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
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/2b2m638sjbpdsypx564aidc76vj3a3h4-source`
```
### Notify maintainers

@dtomvan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513758
