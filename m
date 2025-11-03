From: "umbrageodotus" <umbrageodotus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error rebuilding.
Date: Mon, 03 Nov 2025 18:45:59 +0000
Message-ID: <458192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458192
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`systemd.user.tmpfiles.rules` has been superseeded by `systemd.user.tmpfiles.settings`.

### Steps to reproduce

...use unstable.

### Expected behaviour

Builds normally.

### Screenshots

_No response_

### Relevant log output

```console
> Building NixOS configuration
error:
       … while calling the 'head' builtin
         at /nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - asothii profile: The option definition `systemd.user.tmpfiles.rules' in `/nix/store/c5fbbc8slrxrvvivi6rkxl132k2s98bh-source/home-manager/service.nix' no longer has any effect; please remove it.
       It has been replaced by 'systemd.user.tmpfiles.settings'.
┏━ 1 Errors:
 ⋮
┃        - asothii profile: The option definition `systemd.user.tmpfiles.rules' in `/nix/store/c5fbbc8slrxrvvivi6rkxl132k2s98bh-source/home-manager/service.nix' no…
┃        It has been replaced by 'systemd.user.tmpfiles.settings'.
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 18:42:39 after 2s
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458192
