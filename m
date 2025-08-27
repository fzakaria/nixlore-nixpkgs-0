From: "Jaakkonen" <Jaakkonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: PDM
Date: Wed, 27 Aug 2025 13:05:01 +0000
Message-ID: <437510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437510
X-GitHub-Login: Jaakkonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

PDM [package.nix](https://github.com/NixOS/nixpkgs/blob/bdc7ac1f0a571250c783442ca32e41007a53251d/pkgs/by-name/pd/pdm/package.nix#L30) specifies both `rev` and a `tag` for `resolvelib` which when building gives the following error:
```
       error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```
[resolvelib nixpkg](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/resolvelib/default.nix) is using `tag` now so the PDM override should also use `tag` for the override.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/eval/1818020?filter=pdm&compare=1818008&full=#tabs-errors

### Relevant log output

<spoiler>
```console
in job ‘perceptualdiff.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:469:35:
          468|     in
          469|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          470|

       … while evaluating the attribute 'outPath'
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:458:13:
          457|           value = commonAttrs // {
          458|             outPath = output.outPath;
             |             ^
          459|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-3.18.0-unstable-2024-04-18: «insecure»: is marked as insecure

in job ‘percollate.aarch64-darwin’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:469:35:
          468|     in
          469|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          470|

       … while evaluating the attribute 'outPath'
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:458:13:
          457|           value = commonAttrs // {
          458|             outPath = output.outPath;
             |             ^
          459|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate chromium-139.0.7258.154: «unsupported»: is not available on the requested hostPlatform:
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
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]

in job ‘pentobi.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:469:35:
          468|     in
          469|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          470|

       … while evaluating the attribute 'outPath'
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:458:13:
          457|           value = commonAttrs // {
          458|             outPath = output.outPath;
             |             ^
          459|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate qtwebengine-5.15.19: «insecure»: is marked as insecure

in job ‘percollate.x86_64-darwin’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:469:35:
          468|     in
          469|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          470|

       … while evaluating the attribute 'outPath'
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:458:13:
          457|           value = commonAttrs // {
          458|             outPath = output.outPath;
             |             ^
          459|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate chromium-139.0.7258.154: «unsupported»: is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-darwin"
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
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]

in job ‘pdm.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:469:35:
          468|     in
          469|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          470|

       … while evaluating the attribute 'outPath'
         at /nix/store/vzi81i1bxn529085x9daa1ns2yhmm98d-source/lib/customisation.nix:458:13:
          457|           value = commonAttrs // {
          458|             outPath = output.outPath;
             |             ^
          459|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```
</spoiler>

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250822.f937f8e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bs1sz392mx4ig6l17a6baj8qv1w9pr4s-source`

### Notify maintainers

@cpcloud @natsukium @misilelab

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437510
