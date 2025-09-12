From: "jmberg" <jmberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: include dir / idirafter ordering confusion
Date: Fri, 12 Sep 2025 20:09:37 +0000
Message-ID: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465
X-GitHub-Login: jmberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The clang wrapper appears to have some confusion in the include paths ordering, which is one reason it's currently unable to compile the current Linux kernel's ARCH=um.

(As one of the upstream ARCH=um maintainers I'm trying to do this, and we might try to address the issue, but it's not trivial due to this bug and #368850)

### Steps to reproduce

I think it effectively reduces to this simple test case:
```
touch fcntl.h
cat > test.c << EOF
#include <fcntl.h>
int main(int argc, char **argv) { return F_DUPFD; }
EOF
clang -idirafter . -o test test.c
```
With `-idirafter` the current dir (`.`) should come after the system include paths, not before.

### Expected behaviour

clang successfully compiles the test program

### Screenshots

_No response_

### Relevant log output
```console
$ clang -idirafter . -o test test.c 
test.c:4:12: error: use of undeclared identifier 'F_DUPFD'
    4 |     return F_DUPFD;
      |            ^
1 error generated.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-40-generic, Ubuntu, 22.04 (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@dtzWill @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann @dtzWill @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442465
