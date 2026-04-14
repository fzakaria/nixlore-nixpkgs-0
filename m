From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gjs: pkgsCross.aarch64-multiplatform.gjs fails on x86_64-linux
Date: Tue, 14 Apr 2026 20:13:38 +0000
Message-ID: <510081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510081
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

```
nix build .#pkgsCross.aarch64-multiplatform.gjs 
```
fails with:

```
       > Run-time dependency gtk+-3.0 found: NO (tried pkgconfig and cmake)
       > Run-time dependency gtk4 found: NO (tried pkgconfig and cmake)
       >
       > meson.build:254:4: ERROR: Problem encountered: You have neither GTK 3 nor 4 available.
       > GTK is not required, but without at least one of these versions you'll be
       > skipping a lot of tests. Configure with -Dskip_gtk_tests=true if that's
       > intentional.
```

### Steps to reproduce

On x86_64-linux: `nix build .#pkgsCross.aarch64-multiplatform.gjs`

### Expected behaviour

Package cross compiles cleanly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround, skip the tests on cross-compilation: 
```patch
   mesonFlags = [
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMusl) [
     "-Dprofiler=disabled"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "-Dskip_gtk_tests=true"
   ];
```

May be somewhat related to https://github.com/NixOS/nixpkgs/issues/480547, but error looks slightly different.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260410.54170c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/m5dr0w2wb9lca77ar3idab31szd6mix7-source`

### Notify maintainers

@NixOS/gnome 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510081
