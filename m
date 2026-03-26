From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NSS_WRAPPER: darwin-rebuild fails with "Refusing to evaluate package 'nss_wrapper-1.1.16'" on aarch64-darwin
Date: Thu, 26 Mar 2026 14:21:54 +0000
Message-ID: <503755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503755
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting to do a darwin-rebuild after updating the latest flake(s) when the following error occurs:

 ```
error: Refusing to evaluate package 'nss_wrapper-1.1.16' in /nix/store/y6h6bsd3ihyxbnmb53dldxz1j1g0lap7-source/pkgs/by-name/ns/nss_wrapper/package.nix:24 becaus…
┃        - broken: This package is broken.
```
### Steps to reproduce

nix flake update
nh darwin switch

### Expected behaviour

I would expect that this package, if required is not broken on aarch64-darwin

### Screenshots

_No response_

### Relevant log output
```console
> Building Darwin configuration
path '/private/etc/nix-darwin/modules' does not contain a 'flake.nix', searching up
warning: Git tree '/private/etc/nix-darwin' has uncommitted changes
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'darwin-system-26.05.da529ac'
         whose name attribute is located at «https://api.flakehub.com/f/pinned/NixOS/nixpkgs/0.1.969196%2Brev-46db2e09e1d3f113a13c0d7b81e2f221c63b8ce9/019d279e-af65-79ce-92be-5dee7b1e36d4/source.tar.gz»/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-26.05.da529ac'
         at «https://api.flakehub.com/f/pinned/nix-darwin/nix-darwin/0.1.2339%2Brev-da529ac9e46f25ed5616fd634079a5f3c579135f/019ccf20-8385-79ac-9a17-563017c4801d/source.tar.gz»/modules/system/default.nix:89:7:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |       ^
           90|

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/wgjaf1ykhjakhq0b3fkm0w54axy2rp7m-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.applications.text':

       … while evaluating definitions from `/nix/store/wgjaf1ykhjakhq0b3fkm0w54axy2rp7m-source/modules/system/applications.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'nss_wrapper-1.1.16' in /nix/store/y6h6bsd3ihyxbnmb53dldxz1j1g0lap7-source/pkgs/by-name/ns/nss_wrapper/package.nix:24 because it has problems:
       - broken: This package is broken.

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             nss_wrapper.broken = "warn"; # or "ignore"
           };
         }
┏━ 1 Errors:
 ⋮
┃
┃        … while evaluating derivation 'darwin-system-26.05.da529ac'
┃          whose name attribute is located at «https://api.flakehub.com/f/pinned/NixOS/nixpkgs/0.1.969196%2Brev-46db2e09e1d3f113a13c0d7b81e2f221c63b8ce9/019d279e-af65-79…
┃
┃        … while evaluating attribute 'activationScript' of derivation 'darwin-system-26.05.da529ac'
┃          at «https://api.flakehub.com/f/pinned/nix-darwin/nix-darwin/0.1.2339%2Brev-da529ac9e46f25ed5616fd634079a5f3c579135f/019ccf20-8385-79ac-9a17-563017c4801d/sourc…
┃            88|
┃            89|       activationScript = cfg.activationScripts.script.text;
┃              |       ^
┃            90|
┃
┃        … while evaluating the option `system.activationScripts.script.text':
┃
┃        … while evaluating definitions from `/nix/store/wgjaf1ykhjakhq0b3fkm0w54axy2rp7m-source/modules/system/activation-scripts.nix':
┃
┃        … while evaluating the option `system.activationScripts.applications.text':
┃
┃        … while evaluating definitions from `/nix/store/wgjaf1ykhjakhq0b3fkm0w54axy2rp7m-source/modules/system/applications.nix':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: Refusing to evaluate package 'nss_wrapper-1.1.16' in /nix/store/y6h6bsd3ihyxbnmb53dldxz1j1g0lap7-source/pkgs/by-name/ns/nss_wrapper/package.nix:24 becaus…
┃        - broken: This package is broken.
┃
┃        See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
┃        To allow evaluation regardless, use:
┃        - Nixpkgs import: import nixpkgs { config = <below code>; }
┃        - NixOS: nixpkgs.config = <below code>;
┃        - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
┃
┃          {
┃            problems.handlers = {
┃              nss_wrapper.broken = "warn"; # or "ignore"
┃            };
┃          }
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 08:17:54 after 3s
Error:
   0: Failed to build Darwin configuration
   1: Command exited with status Exited(1)
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info
copying path '/nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.17.0) 2.33.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0zjk4bg7bw2zsh3w0rnyn4b4hfiw0s9n-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503755
