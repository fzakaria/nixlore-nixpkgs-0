From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guile-chickadee: could not find library ("libmpg123")
Date: Sat, 10 Jan 2026 10:01:49 +0000
Message-ID: <478684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478684
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Trying to execute the `chickadee` binary fails at runtime. I noticed this when following the [Getting Started Guide on the Chickadee website](https://files.dthompson.us/docs/chickadee/latest/Getting-Started.html#Getting-Started).

### Steps to reproduce

Create the following file and save it as `hello.scm`:
``` chickadee
(define (draw alpha)
  (draw-text "Hello, world!" (vec2 64.0 240.0)))
```
In a shell with `guile-chickadee`, run:
``` bash
chickadee play hello.scm
```
You should see the following error:
```
Backtrace:
In ice-9/boot-9.scm:
  3275:13 19 (_)
In ice-9/threads.scm:
    399:8 18 (_ _)
In ice-9/boot-9.scm:
  3564:20 17 (_)
   2858:4 16 (save-module-excursion _)
  3584:26 15 (_)
In unknown file:
          14 (primitive-load-path "chickadee/audio" #<procedure 7fc4…>)
In ice-9/boot-9.scm:
  3943:23 13 (_)
   3431:4 12 (define-module* _ #:filename _ #:pure _ #:version _ # _ …)
  3444:24 11 (_)
   222:17 10 (map1 (((chickadee audio mpg123)) ((chickadee # #) …) …))
  3349:17  9 (resolve-interface (chickadee audio mpg123) #:select _ # …)
In ice-9/threads.scm:
    399:8  8 (_ _)
In ice-9/boot-9.scm:
  3275:13  7 (_)
In ice-9/threads.scm:
    399:8  6 (_ _)
In ice-9/boot-9.scm:
  3564:20  5 (_)
   2858:4  4 (save-module-excursion #<procedure 7fc4acffcba0 at ice-…>)
  3584:26  3 (_)
In unknown file:
           2 (primitive-load-path "chickadee/audio/mpg123" #<procedu…>)
In chickadee/audio/mpg123.scm:
    90:14  1 (_)
In chickadee/config.scm:
     46:7  0 (dynamic-link* ("libmpg123"))

chickadee/config.scm:46:7: In procedure dynamic-link*:
could not find library ("libmpg123")
```
### Expected behaviour

`libmpg123` should be resolved correctly and the script should run.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251028-64b9427
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rrr/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rrr/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/rrr/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rrr/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rrr/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4jbz3i0g2wfh8px52daizqm5bxif7dz8-lix-2.94.0-pre20251028-64b9427/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@chitochi (sorry if tagged by accident, i think you are the right person? the package lists a "chito")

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478684
