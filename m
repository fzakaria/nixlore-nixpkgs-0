From: "CrashAndSideburns" <CrashAndSideburns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/guix: `guix pull` fails with `gcrypt`-related error
Date: Wed, 01 Apr 2026 03:08:15 +0000
Message-ID: <505534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505534
X-GitHub-Login: CrashAndSideburns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After installing enabling the Guix service, running `guix pull` fails with the following error:
```
substitute: Backtrace:
substitute: In ice-9/boot-9.scm:
substitute:   1755:12  8 (with-exception-handler _ _ #:unwind? _ #:unwind-for-type _)
substitute: In unknown file:
substitute:            7 (apply-smob/0 #<thunk 7fbcc71cd300>)
substitute: In ice-9/boot-9.scm:
substitute:     724:2  6 (call-with-prompt _ _ #<procedure default-prompt-handler (k proc)>)
substitute: In ice-9/eval.scm:
substitute:     619:8  5 (_ #(#(#<directory (guile-user) 7fbcc71d1c80>)))
substitute: In guix/ui.scm:
substitute:    2369:7  4 (run-guix . _)
substitute:   2332:10  3 (run-guix-command _ . _)
substitute: In guix/scripts/substitute.scm:
substitute:    732:20  2 (guix-substitute "--query")
substitute: In ice-9/ports.scm:
substitute:    439:17  1 (call-with-input-file _ _ #:binary _ #:encoding _ #:guess-encoding _)
substitute: In gcrypt/pk-crypto.scm:
substitute:    114:12  0 (_ _)
substitute: 
substitute: gcrypt/pk-crypto.scm:114:12: In procedure string->canonical-sexp: gcrypt: Invalid length specifier in S-expression
guix pull: error: `/nix/store/r954qryd6yfn4a4g6mfgds9k5r5dfmd1-guix-1.4.0-unstable-2025-06-24/bin/guix substitute' died unexpectedly
```
### Steps to reproduce

Install Guix by adding
```
service.guix.enable = true;
```
to Nix derivation, then run `guix pull`.

### Expected behaviour

`guix pull` should run successfully.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 25.11 (Xantusia), 25.11.20260324.1073dad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/03d4shy8nbqgsrq7q3amqgc461lvds92-source`
```
### Notify maintainers

@foo-dogsquared

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505534
