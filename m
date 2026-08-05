From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: frei0r
Date: Wed, 05 Aug 2026 05:34:44 +0000
Message-ID: <549395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549395
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

To be clear, it does not occur on unstable. It occurs on master. I ran into this issue while trying to build `auto-editor` on master (tested on `86ac3ea3f1c514eaadabbfdfd44f7e139678452f`)

0. Be on aarch64-darwin
1. Clone the `master` branch
2. Checkout `86ac3ea3f1c514eaadabbfdfd44f7e139678452f`
3. `nix build .#frei0r`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/frei0r.aarch64-darwin

### Relevant log output
```console
$ nix build .#frei0r --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'frei0r-plugins-3.2.1'
         whose name attribute is located at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildInputs' of derivation 'frei0r-plugins-3.2.1'
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       … while evaluating list element at index 1

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'gavl-2.0.1'
         whose name attribute is located at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildInputs' of derivation 'gavl-2.0.1'
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       … while evaluating list element at index 1

       … in the condition of the assert statement
         at /Users/utopiatopia/Desktop/nixpkgs/lib/customisation.nix:432:13:
          431|           outPath =
          432|             assert condition;
             |             ^
          433|             drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:727:9:
          726|         valid = "no";
          727|         handled = handle {
             |         ^
          728|           inherit attrs meta;

       … from call site
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:727:19:
          726|         valid = "no";
          727|         handled = handle {
             |                   ^
          728|           inherit attrs meta;

       … while calling 'handle'
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:664:5:
          663|   handle =
          664|     {
             |     ^
          665|       attrs,

       … while calling the 'seq' builtin
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:698:5:
          697|     # Give all warnings first, then error if any
          698|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          699|

       … while calling the 'throw' builtin
         at /Users/utopiatopia/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:686:13:
          685|           else
          686|             throw msg;
             |             ^
          687|

       error: Refusing to evaluate package 'libdrm-2.4.134' in /nix/store/k1lm1rjw4rm6hlakmiwfs8mypv7px1bm-source/pkgs/by-name/li/libdrm/package.nix:69 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "x86_64-linux"
           "aarch64-linux"
           "i686-cygwin"
           "x86_64-cygwin"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
           "x86_64-solaris"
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

The logs are from my system, not Hydra. However, this shouldn't matter, since it's an evaluation error, not a exactly a "build error." This issue is important, as `ffmpeg-full` relies on this package, and will fail to build due to this. I bisected this issue, and it seems to crop up with #548723. Removing libdrm for Darwin builds does not help either, as it requires glibc, which cannot be used on Darwin. From #518837, I thought disabling `gavl` would be the best option, since upstream `gavl` has said that building on non-Linux systems will be a pain. Attempting that, `qtwebengine` fails to build for some mysterious reason (missing cpp standard libraries?). I can't be bothered to look into this further.

As for how this wasn't caught earlier, I presume this is due to the evaluation error on aarch64-darwin, and evaluation errors from bad platforms == unsupported, and therefore it's fine according to Hydra and `nixpkgs-review`?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.8.2) 2.30.1`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@nick-linux8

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549395
