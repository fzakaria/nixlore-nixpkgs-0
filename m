From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: pkgsCross.aarch64-multiplatform.mutter fails on x86_64-linux
Date: Wed, 15 Apr 2026 22:11:17 +0000
Message-ID: <510432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510432
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Cross compilation of mutter fails due to python helper tool dependency.

### Steps to reproduce

`nix build .#pkgsCross.aarch64-multiplatform.mutter`

### Expected behaviour

Successful cross-compilation.

### Screenshots

_No response_

### Relevant log output

```console
[733/867] Generating tools/gdctl-bash-completion with a custom command (wrapped by meson to capture output)
FAILED: [code=1] tools/gdctl 
/nix/store/spa6c5cncl4p15nz31ccjhy44w13mym2-meson-1.9.1/bin/meson --internal exe --capture tools/gdctl -- /nix/store/238hdn8l10nqp8ag5xhk001h7rvasnq5-python3.13-argcomplete-3.6.2-aarch64-unknown-linux->
....
OSError: [Errno 8] Exec format error: '/nix/store/238hdn8l10nqp8ag5xhk001h7rvasnq5-python3.13-argcomplete-3.6.2-aarch64-unknown-linux-gnu/bin/register-python-argcomplete'
```

### Additional context

Possible workaround or fix:

```patch
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -56,6 +56,7 @@
   gnome-settings-daemon,
   xorgserver,
   python3,
+  python3Packages,
   wayland-scanner,
   wrapGAppsHook4,
   gi-docgen,
@@ -117,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     pkg-config
     python3
-    python3.pkgs.argcomplete # for register-python-argcomplete
+    python3Packages.argcomplete # for register-python-argcomplete
     wayland-scanner
     wrapGAppsHook4
     gi-docgen
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510432
