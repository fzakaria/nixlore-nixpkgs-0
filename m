From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maestral-gui: crash on startup
Date: Wed, 19 Nov 2025 05:14:55 +0000
Message-ID: <463087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463087
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The program crashes on startup.

### Steps to reproduce

Run `maestral_qt` on a NixOS GNOME 49 system.  I'm not sure about other desktop environments.

### Expected behaviour

Program runs without crashing

### Screenshots

_No response_

### Relevant log output

```console
$ maestral_qt
QImage::pixel: coordinate (0,0) out of range
...
QImage::pixel: coordinate (0,0) out of range

(python3.13:6627): GLib-GIO-ERROR **: 22:55:38.156: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap      (core dumped) maestral_qt
```

### Additional context

This only started happening after upgrading to GNOME 49. I was able to get the package working again with this override:
```nix
pkgs.maestral-gui.overridePythonAttrs (prev: {
  dontWrapGApps = true;
  nativeBuildInputs = [ pkgs.wrapGAppsHook3 ] ++ prev.nativeBuildInputs;
  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ] ++ prev.makeWrapperArgs;
});
```

I also found this issue which is very similar but for mkvtoolnix: https://github.com/NixOS/nixpkgs/issues/463016

Did something change with GNOME 49 that would require wrapping packages like this that didn't need wrapping previously?

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`
```

### Notify maintainers

@peterhoeg
@SFrijters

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463087
