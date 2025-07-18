From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gale
Date: Fri, 18 Jul 2025 20:59:55 +0000
Message-ID: <426489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426489
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

install gale

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nh os switch
> Building NixOS configuration
fetching git input 'git+file:///home/soliprem/.config/nix-config'
warning: Git tree '/home/soliprem/.config/nix-config' is dirty
fetching git input 'git+https://github.com/ogios/freedesktop-icons'
fetching git input 'git+https://github.com/ogios/pulse-binding-rust.git'
fetching git input 'git+https://github.com/ogios/pulse-binding-rust.git'
fetching git input 'git+https://github.com/ogios/pulse-binding-rust.git'
fetching git input 'git+https://git.sr.ht/~zethra/linicon-theme'
fetching git input 'git+https://github.com/Smithay/client-toolkit.git'
error:
       … while calling the 'head' builtin
         at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.
┏━ 1 Errors:
┃ error:
┃        … while calling the 'head' builtin
┃          at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/attrsets.nix:1534:13:
┃          1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1534|             head values
┃              |             ^
┃          1535|           else
┃
┃        … while evaluating the attribute 'value'
┃          at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/modules.nix:1086:7:
┃          1085|     // {
┃          1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1087|       inherit (res.defsFinal') highestPrio;
┃
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃
┃        error: pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-…
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 21:50:16 after 21s
Error:
   0: Command exited with status Exited(1)
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/soliprem/.config/nix/nix.conf:/home/soliprem/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/soliprem/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/soliprem/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/soliprem/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/soliprem/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gdkx2ppnfdi23ik1z6073qn9rradma8-lix-2.94.0-dev-pre20250707-fc3261c/share`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers


@TomaSajt @notohh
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
GitHub: https://github.com/NixOS/nixpkgs/issues/426489
