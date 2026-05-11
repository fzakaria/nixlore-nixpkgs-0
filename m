From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: python3.pkgs.python forgets previous packageOverrides
Date: Mon, 11 May 2026 03:35:56 +0000
Message-ID: <518916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518916
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`python3-overridden.pkgs.python` doesn't remember the `packageOverrides` that `python3-override` bears.

Many packages have `python3Packages` in their `<pkg>.override` interface and expects users to make their own overriding as `(python3.override { packageOverrides = ...; }).pkgs` and pass the set as `python3Packages`.

If the package receiving the overridden `python3Packages` would like to create a `passthru` function that construct a custom Python environment with `python3.withPackages`, it would call `python3Packages.python.withPackages`. It is natural to expect user overriding to be propagated to the constructed environment, but `python3-overridden.pkgs.python` doesn't carry it.

This issue is affecting PR #518828 which provides `plover_4.withPlugins` and `plover_5.withPlugins`. `plover[_*]` themselves are Python applications referencing the Python package of the same name, and their `passsthru.withPlugins` construct a wrapper around the `python3.withPackages` with both `python3Packages.plover` and the selected plugins.

### Steps to reproduce

The following Nix expression evaluates to the `python3Packages.requests` package:
```nix
(pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.foo
```
But the following complains `error: attribute 'foo' missing`:
```nix
(pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.python.pkgs.foo
```
The following repeated overriding evaluates to the `python3Packages.requests` package:
```nix
((pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packageOverrides or (_: _: { })
      (final: previous: { bar = final.foo; });
})).pkgs.bar
```
but the following complains `error: attribute 'foo' missing`:
```nix
((pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packaegOverrides or (_: _: { })
      (final: previous: { foo = final.requests; });
})).pkgs.python3.override (previousArgs: {
  packageOverrides =
    lib.composeExtensions
      previousArgs.packageOverrides or (_: _: { })
      (final: previous: { bar = final.foo; });
})).pkgs.bar
```
### Expected behaviour

Both expressions that failed in the reproduction steps should evaluates to the `python3Packages.requests` package.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`

### Notify maintainers

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518916
