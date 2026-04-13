From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium: 1.112.01907 fails to build on aarch64-darwin
Date: Mon, 13 Apr 2026 11:37:12 +0000
Message-ID: <509532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509532
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Build of `vscodium` fails on `aarch64-darwin`.

### Steps to reproduce
```
git clone --depth 1 https://github.com/NixOS/nixpkgs.git nixpkgs-master
cd nixpkgs-master

# Try build with full logs
nix build .#vscodium -L --show-trace --keep-going 2>&1 | tee /tmp/vscodium-master-build.log
```
```sh
nix eval .#vscodium.meta.platforms --json | jq
nix eval .#vscodium.pname
nix eval .#vscodium.version

[
  "x86_64-linux",
  "x86_64-darwin",
  "aarch64-linux",
  "aarch64-darwin",
  "armv7l-linux",
  "loongarch64-linux"
]
"vscodium"
"1.112.01907"
```
### Expected behaviour

Package should build on `aarch64-darwin` as it did before and platform is listed as supported.

### Screenshots

_No response_

### Relevant log output
```console
λ nix build .#vscodium -L --show-trace --keep-going 2>&1 | tee /tmp/vscodium-master-build.log
fetching git input 'git+file:///Users/<USER>/nixpkgs-master'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'vscodium-1.112.01907'
         whose name attribute is located at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/make-derivation.nix:541:11
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/make-derivation.nix:541:11:
          540|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          541|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          542|             let

       … while evaluating attribute 'preFixup' of derivation 'vscodium-1.112.01907'
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/applications/editors/vscode/generic.nix:349:5:
          348|
          349|     preFixup = ''
             |     ^
          350|       gappsWrapperArgs+=(

       … from call site
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/applications/editors/vscode/generic.nix:357:11:
          356|         --prefix PATH : ${
          357|           lib.makeBinPath [
             |           ^
          358|             # for moving files to trash

       … while calling 'makeSearchPathOutput'
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/strings.nix:606:21:
          605|   makeSearchPathOutput =
          606|     output: subDir: pkgs:
             |                     ^
          607|     makeSearchPath subDir (map (lib.getOutput output) pkgs);

       … from call site
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/strings.nix:607:5:
          606|     output: subDir: pkgs:
          607|     makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          608|

       … while calling 'makeSearchPath'
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/strings.nix:568:13:
          567|   makeSearchPath =
          568|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |             ^
          569|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/strings.nix:568:20:
          567|   makeSearchPath =
          568|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                    ^
          569|

       … while calling anonymous lambda
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/strings.nix:568:47:
          567|   makeSearchPath =
          568|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                               ^
          569|

       … while evaluating condition
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/lib/customisation.nix:428:22:
          427|             outPath =
          428|               assert condition;
             |                      ^
          429|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/check-meta.nix:685:9:
          684|         valid = "no";
          685|         handled = handle {
             |         ^
          686|           inherit attrs meta;

       … from call site
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/check-meta.nix:685:19:
          684|         valid = "no";
          685|         handled = handle {
             |                   ^
          686|           inherit attrs meta;

       … while calling 'handle'
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/check-meta.nix:626:5:
          625|   handle =
          626|     {
             |     ^
          627|       attrs,

       … while calling the 'seq' builtin
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/check-meta.nix:660:5:
          659|     # Give all warnings first, then error if any
          660|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          661|

       … caused by explicit throw
         at /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/stdenv/generic/check-meta.nix:648:13:
          647|           else
          648|             throw msg;
             |             ^
          649|

       error: Refusing to evaluate package 'glibc-nolibgcc-2.42-51' in /nix/store/agxqflcjdm65wkv7wbgidfj8pdpw4yxn-source/pkgs/development/libraries/glibc/default.nix:218 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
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


       note: trace involved the following derivations:
       derivation 'vscodium-1.112.01907'
```
### Additional context

_No response_

### System metadata
```sh
λ nix run .#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/<USER>/.config/nix/nix.conf:/Users/<USER>/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/<USER>/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9h99ygmv4hzm7dgqmbz9779rd9w7flgh-lix-2.94.0/share`
 - nixpkgs: `not found`
```
```sh
λ   nix --version
uname -a
nix eval --impure --expr builtins.currentSystem

nix (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/<USER>/.config/nix/nix.conf:/Users/<USER>/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/<USER>/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9h99ygmv4hzm7dgqmbz9779rd9w7flgh-lix-2.94.0/share
Darwin ... 25.4.0 Darwin Kernel Version 25.4.0: Thu Mar 19 19:33:25 PDT 2026; root:xnu-12377.101.15~1/RELEASE_ARM64_T6041 arm64 arm Darwin
"aarch64-darwin"
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/509532
