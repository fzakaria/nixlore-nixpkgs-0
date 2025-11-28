From: "InvalidFunction0" <InvalidFunction0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnome-shell
Date: Fri, 28 Nov 2025 13:15:50 +0000
Message-ID: <465940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465940
X-GitHub-Login: InvalidFunction0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. attempt to build a system with gnome-shell depended upon
2. fail to build due to webkitgtk dependency

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
┏━ 1 Errors:
 ⋮
┃              |     ^
┃            28|       lib.removeAttrs alias [ "recurseForDerivations" ]
┃
┃        … from call site
┃          at /nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source/pkgs/top-level/aliases.nix:220:67:
┃           219|   mapAliases =
┃           220|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
┃              |                                                                   ^
┃           221|
┃
┃        … while calling 'checkInPkgs'
┃          at /nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source/pkgs/top-level/aliases.nix:216:8:
┃           215|   checkInPkgs =
┃           216|     n: alias:
┃              |        ^
┃           217|     if builtins.hasAttr n super then abort "Alias ${n} is still in all-packages.nix" else alias;
┃
┃        … while calling the 'throw' builtin
┃          at /nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source/pkgs/top-level/aliases.nix:1655:15:
┃          1654|   webfontkitgenerator = webfont-bundler; # Added 2025-07-27
┃          1655|   webkitgtk = throw "'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly"; #…
┃              |               ^
┃          1656|   webkitgtk_4_0 = throw "'webkitgtk_4_0' has been removed, port to `libsoup_3` and switch to `webkitgtk_4_1`"; # Added 2025…
┃
┃        error: 'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 12:59:46 after 14s
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)
```

### Additional context

I use NixOS unstable, but am stuck on nixpkgs 25.11 due to this build failure.

`gnome-shell` is only a dependency of home-manager on my system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465940
