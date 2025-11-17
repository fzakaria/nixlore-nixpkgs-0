From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gjs: doesn't build with `doCheck = false`
Date: Mon, 17 Nov 2025 20:13:16 +0000
Message-ID: <462685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When overriding gjs with `doCheck = false` it fails to build.
This causes the system config for my Surface tablet (where I override libwacom) to fail to build. I disabled gjs's tests because they fail on my build server with ZFS filename normalization.

### Steps to reproduce

```
nix-build -E 'with import ./. { }; gjs.overrideAttrs { doCheck = false; }'
```

### Expected behaviour

It should build with tests disabled.

### Screenshots

_No response_

### Relevant log output

```console
Run-time dependency gtk+-3.0 found: NO (tried pkgconfig and cmake)
Run-time dependency gtk4 found: NO (tried pkgconfig and cmake)

meson.build:254:4: ERROR: Problem encountered: You have neither GTK 3 nor 4 available.
GTK is not required, but without at least one of these versions you'll be
skipping a lot of tests. Configure with -Dskip_gtk_tests=true if that's
intentional.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3

### Notify maintainers

@NixOS/gnome 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462685
