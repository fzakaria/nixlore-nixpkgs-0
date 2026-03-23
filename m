From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steel: fails to launch `forge`
Date: Mon, 23 Mar 2026 17:05:23 +0000
Message-ID: <502723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502723
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`forge`, the steel package manager, fails to run and throws a `TypeMismatch` error.

### Steps to reproduce
```
$ nix shell github:NixOS/nixpkgs/nixos-unstable#steel --command forge
note:
   ┌─ #%private/steel/contract:64:16
   │
64 │         (list (reverse accum) (car lst))
   │                ^^^^^^^

error[E03]: TypeMismatch
   ┌─ #%private/steel/contract:64:16
   │
64 │         (list (reverse accum) (car lst))
   │                ^^^^^^^ reverse expects a list, found: ((FlatContract) . "Return the first tail of the list, where the given proc returns a true value,\nwhen applied to the car. Returns `#f`, if no element is found.\n\nThis procedure is equivalent to `member`, but using the given procedure\ninstead of `equal?`.\n\n(memf proc lst) -> (or/c list? #f)\n\n* proc : procedure?\n* lst : list?\n\n# Examples\n\n```scheme\n(memf odd? '(0 2 1 3 4)) ;; => '(1 3 4)\n(memf (λ (x) (char-ci=? #\\D x)) '(#\\a #\\b #\\c #\\d #\\e)) ;; => '(#\\d #\\e)\n(memf (λ (x) (> x 5)) '(0 2 1 3 4)) ;; => #f\n```")
```
Tested on `aarch64-darwin`, `aarch64-linux` and `x86_64-linux`. The error message is the same.

### Expected behaviour

The command is expected to run. It works fine when checking out the same commit referenced in the `package.nix` from the source repository and building from there:
```
$ git checkout e9cb24fe9c6584f4a352c3cb43e7f0bd934e3277
HEAD is now at e9cb24fe clean up tags

$ cargo run -p steel-forge
[some warning messages omitted]
warning: `steel-core` (lib) generated 3 warnings
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.10s
     Running `target/debug/forge`
Forge - the Steel Package Manager

Usage:
  forge <command> [options]

Commands:
  new            Scaffold a new package
  list           List the installed packages
  install        Install a local package
  build          Install the dependencies for the package
  run            Run the entrypoint as specified in the package
```
### Screenshots

_No response_

### Relevant log output
```console
note:
   ┌─ #%private/steel/contract:64:16
   │
64 │         (list (reverse accum) (car lst))
   │                ^^^^^^^

error[E03]: TypeMismatch
   ┌─ #%private/steel/contract:64:16
   │
64 │         (list (reverse accum) (car lst))
   │                ^^^^^^^ reverse expects a list, found: ((FlatContract) . "Return the first tail of the list, where the given proc returns a true value,\nwhen applied to the car. Returns `#f`, if no element is found.\n\nThis procedure is equivalent to `member`, but using the given procedure\ninstead of `equal?`.\n\n(memf proc lst) -> (or/c list? #f)\n\n* proc : procedure?\n* lst : list?\n\n# Examples\n\n\n(memf odd? '(0 2 1 3 4)) ;; => '(1 3 4)\n(memf (λ (x) (char-ci=? #\\D x)) '(#\\a #\\b #\\c #\\d #\\e)) ;; => '(#\\d #\\e)\n(memf (λ (x) (> x 5)) '(0 2 1 3 4)) ;; => #f\n")
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/y6y71j8l59pxwi0yv0907bf957i3dh1x-nixpkgs/nixpkgs`

### Notify maintainers

@HeitorAugustoLN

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502723
