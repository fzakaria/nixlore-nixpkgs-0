From: "magnostherobot" <magnostherobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vips: cannot include vips/vips.h in C project
Date: Sun, 28 Jun 2026 15:55:09 +0000
Message-ID: <536346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536346
X-GitHub-Login: magnostherobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When attempting to compile a C project that includes `<vips/vips.h>`, compilation fails with a fatal error: `vips/vips.h` tries to include `<glib.h>`, which cannot be found.

### Steps to reproduce

1. Clone this repo I made to showcase the problem: https://github.com/magnostherobot/nixpkgs-vips-bug
2. Enter the dev shell with `nix shell`
3. Run `make main` to compile main.c

The output I get is:
```console
gcc     main.c   -o main
In file included from main.c:1:
/nix/store/93rh4451ylcpadchfi6vsvckcrrkrm6n-vips-8.18.3-dev/include/vips/vips.h:83:10: fatal error: glib.h: No such file or directory
   83 | #include <glib.h>
      |          ^~~~~~~~
compilation terminated.
make: *** [<builtin>: main] Error 1
```
### Expected behaviour

Project should compile, no errors reported.

### Screenshots

_No response_

### Relevant log output
```console
gcc     main.c   -o main
In file included from main.c:1:
/nix/store/93rh4451ylcpadchfi6vsvckcrrkrm6n-vips-8.18.3-dev/include/vips/vips.h:83:10: fatal error: glib.h: No such file or directory
   83 | #include <glib.h>
      |          ^~~~~~~~
compilation terminated.
make: *** [<builtin>: main] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.93, NixOS, 25.11 (Xantusia), 25.11.20260615.d6df351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/v20zws3a93kdngwc3fgd9c8p3jvnar6j-source`

### Notify maintainers

@KoviRobi
@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536346
