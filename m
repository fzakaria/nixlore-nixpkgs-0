From: "skyraider256526" <skyraider256526@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lorien: fails to install on aarch64-darwin
Date: Mon, 12 Jan 2026 13:59:43 +0000
Message-ID: <479354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479354
X-GitHub-Login: skyraider256526
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Lorien fails to install on aarch64-darwin as alsa-lib is not available for aarch64-darwin, even though it is mentioned in the platforms section it supports aarch64-darwin

### Steps to reproduce

1. Add lorien package to the flake file
2. `nh darwin switch`

### Expected behaviour

lorien should get installed

### Screenshots

https://github.com/user-attachments/assets/9a238d24-a0cf-4a20-a1e1-0c3237bea402

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'darwin-system-26.05.9f48ffa'
         whose name attribute is located at /nix/store/vj1q4lwl495zzvsbgyn3x5iz4w3d4868-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-26.05.9f48ffa'
         at /nix/store/bm9nkwzipn8cnf3w1k980bh4rnyw76k2-source/modules/system/default.nix:89:7:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |       ^
           90|

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/bm9nkwzipn8cnf3w1k980bh4rnyw76k2-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.applications.text':

       … while evaluating definitions from `/nix/store/bm9nkwzipn8cnf3w1k980bh4rnyw76k2-source/modules/system/applications.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘alsa-lib-1.2.14’ in /nix/store/vj1q4lwl495zzvsbgyn3x5iz4w3d4868-source/pkgs/by-name/al/alsa-lib/package.nix:49 is not available on the requested hostPlatform:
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
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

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
┃            "armv7a-linux"
┃            "armv7l-linux"
┃            "i686-linux"
┃            "loongarch64-linux"
┃            "m68k-linux"
┃            "microblaze-linux"
┃            "microblazeel-linux"
┃            "mips-linux"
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
┃            "i686-freebsd"
┃            "x86_64-freebsd"
┃            "aarch64-freebsd"
┃          ]
┃          package.meta.badPlatforms = [ ]
┃        , refusing to evaluate.
┃
┃        a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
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
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 19:12:12 after 8s
Error:
   0: Failed to build Darwin configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693
```
### Additional context

_No response_

### System metadata
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 12 paths will be fetched (1.52 MiB download, 14.83 MiB unpacked):
  /nix/store/8vr957c4bdyvzppa07205az7mm763lg5-bzip2-1.0.8-bin
  /nix/store/4qz030vyw95fyhg30sjakrn6xbr7gnnf-diffutils-3.12
  /nix/store/nnd5xfaqc8inzzd568f5za0gmyiqjmcc-ed-1.22.2
  /nix/store/6cp9fznk8nfjy4iwjbc549dkgpdh2sb0-file-5.45
  /nix/store/2qwdi6ck5svyhn9z5p2dnas89myyghzq-gnu-config-2024-01-01
  /nix/store/p15ia8pn2wxzdqaf07nrwdspfwsyrzyn-gnumake-4.4.1
  /nix/store/n8zq31kl0x63sg14yzi38wd15alk62lc-gnutar-1.35
  /nix/store/f8am9q9vq078lylgwdvbih0iixl6anam-locale-118
  /nix/store/fm2dw9pdvwgpx5kryqhbx8fqfjq8six0-patch-2.8
  /nix/store/cn3gmrrjdwv3b7fz0iwvlzki416alr5m-stdenv-darwin
  /nix/store/r6fzmnq27xy5lqzzcwjqxnb4izkjhry8-update-autotools-gnu-config-scripts-hook
  /nix/store/g3ynv50p3sz2jgz2zv9gjbxs9alcknyx-xz-5.8.1-bin
copying path '/nix/store/f8am9q9vq078lylgwdvbih0iixl6anam-locale-118' from 'https://cache.nixos.org'...
copying path '/nix/store/8vr957c4bdyvzppa07205az7mm763lg5-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4qz030vyw95fyhg30sjakrn6xbr7gnnf-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/6cp9fznk8nfjy4iwjbc549dkgpdh2sb0-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/p15ia8pn2wxzdqaf07nrwdspfwsyrzyn-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n8zq31kl0x63sg14yzi38wd15alk62lc-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/g3ynv50p3sz2jgz2zv9gjbxs9alcknyx-xz-5.8.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nnd5xfaqc8inzzd568f5za0gmyiqjmcc-ed-1.22.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2qwdi6ck5svyhn9z5p2dnas89myyghzq-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/r6fzmnq27xy5lqzzcwjqxnb4izkjhry8-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/fm2dw9pdvwgpx5kryqhbx8fqfjq8six0-patch-2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/cn3gmrrjdwv3b7fz0iwvlzki416alr5m-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/vj1q4lwl495zzvsbgyn3x5iz4w3d4868-source`
 ```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@hqurve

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479354
