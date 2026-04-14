From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: eval error when using `keepDebugInfo`
Date: Tue, 14 Apr 2026 08:55:44 +0000
Message-ID: <509863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509863
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi!,

I am trying more generally to use `stdenvAdapters.overrideMkDerivationArgs` on all top-level derivations in Nixpkgs, and I've come across an issue with the package `php` which I am unable to properly debug. I am looking for help with this from someone more experienced with `php`! For instance, I am unable to figure out how and why `php`'s `overrideAttr`s go through `passthru`, and whether that is related to the eval error I am encountering.

### Steps to reproduce

To facilitate debugging, I came up with the following more minimal reproducer:
```console
cat >test.nix <<EOF
{ inherit (import ./pkgs/top-level {
  overlays = [
    (final: prev: {
      hello = prev.hello.override {
        stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv;
      };
      php = prev.php.override {
        stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv;
      };
    })
  ];
  localSystem = builtins.currentSystem;
}) hello php; }
EOF
```
Placing that file in the root of Nixpkgs, I can observe the following output:
```console
nix-instantiate test.nix -A php
[..]
       error: stack overflow; max-call-depth exceeded
       at /home/aforemny/s/nixpkgs/lib/trivial.nix:1126:19:
         1125|   */
         1126|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                   ^
         1127|
```
### Expected behaviour

I am expecting that applying `keepDebugInfo` to a package does not produce an evaluation error, as it does not when evaluating `hello` (with `keepDebugInfo` similarly applied):
```console
nix-instantiate test.nix -A hello
/nix/store/8425b1bzz4ybz565z8h8cwzbk3fvwz5a-hello-2.12.3.drv
```
This error with `php` arises more generally if one replaces `keepDebugInfo prev.stdenv` with the more general `overrideMkDerivationArgs (_: {})` which should be a no-op.

So any insight into how or why this is happening, or how we might resolve this, would be greatly appreciated!

### Screenshots

_No response_

### Relevant log output
```console
❯ nix-instantiate --expr '(import ./pkgs/top-level {
  overlays = [
    (final: prev: {
      php = prev.php.override {
        stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv;
      };
    })
  ];
  localSystem = builtins.currentSystem;
}).php'
error:
       … while evaluating the attribute 'php'
         at «string»:4:7:
            3|     (final: prev: {
            4|       php = prev.php.override {
             |       ^
            5|         stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:4:13:
            3|     (final: prev: {
            4|       php = prev.php.override {
             |             ^
            5|         stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: stack overflow; max-call-depth exceeded
       at /home/aforemny/s/nixpkgs/lib/trivial.nix:1126:19:
         1125|   */
         1126|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                   ^
         1127|
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: e4888ca9dbf41c37fd55075c9f13469d189969a1src`
```
### Notify maintainers

@Ma27 @aanderse @piotrkwiecinski @talyz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/509863
