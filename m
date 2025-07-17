From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: msmtp: fails to build
Date: Thu, 17 Jul 2025 19:58:46 +0000
Message-ID: <426195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426195
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When rebuiding my system (using flakes), I get this error, see log below.
(both nixos-25.05 and unstable)

### Steps to reproduce

Not sure. In nixpkgs repo on current master I can call `nix-shell -p msmtp -I .`
So maybe it's the module, not the package? Beside in systemPackages I also use msmtp like this:

```nix
  programs.msmtp = {
    enable = true;
    setSendmail = true;
    defaults = {
      port = 587;
      tls = true;
      auth = true;
    };
    accounts.test = {
      ...
    };
```

### Expected behaviour

Should build

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/7mn2fbdww34kbkfi9pn43i9if0d0f8wz-msmtp-binaries-1.8.26.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l125sqrkvd74hkzdpjjv8m2jp6mqllrk-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: autoreconfPhase
       > autoreconf: Entering directory `.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force
       > configure.ac:46: warning: macro 'AM_GNU_GETTEXT' not found in library
       > autoreconf: configure.ac: tracing
       > autoreconf: configure.ac: not using Libtool
       > autoreconf: running: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf --force
       > configure.ac:46: error: possibly undefined macro: AM_GNU_GETTEXT
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/7mn2fbdww34kbkfi9pn43i9if0d0f8wz-msmtp-binaries-1.8.26.drv
error: 1 dependencies of derivation '/nix/store/9qinc3xwqqnzbnjwjv13nvn0gk9rvyn3-msmtp-1.8.26.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3lpl66nkln8bgazpyjv1fv0czhxxr2hy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3icnh5grdr1504zy9w46n8xjqbay56f5-nixos-system-laptop-25.05.20250715.32a4e87.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05, nixos-22.11-22.11, nixos-23.05-23.05, nixos-23.11-23.11, nixos-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/426195
