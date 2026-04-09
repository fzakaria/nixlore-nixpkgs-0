From: "awauck-sensonix" <awauck-sensonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: surf: broken in nixpkgs 25.11
Date: Thu, 09 Apr 2026 14:44:49 +0000
Message-ID: <508340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508340
X-GitHub-Login: awauck-sensonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `surf` package is broken and cannot be installed.  If the `broken` flag is overridden, it still fails to build.  I am working on a product that relies on `surf`, so I did some digging and figured out what was wrong.  If the `gtk2`, `libsoup_2_4`, and `webkitgtk_4_0` dependencies are updated to `gtk3`, `libsoup_3`, and `webkitgtk_4_1` and the git ref is updated to the latest from upstream git, it will build, and it will run just fine if Wayland isn't available.  However, if Wayland is available, it will run as a Wayland app.  This is a problem because `surf` wants to manipulate some X11 atoms.  When it tries to determine its X11 window ID, it crashes.  The proper solution would be for `surf` to properly support Wayland.  In the meantime, I have worked around the problem by forcing `GDK_BACKEND=x11` in the wrapper like so:
```
      gappsWrapperArgs+=(
        --suffix PATH : ${depsPath}
        --set GDK_BACKEND x11
      )
```

I have provided a PR for this: #508345.

### Steps to reproduce

1. Try to run `nix-shell -p surf`.  Observe that it refuses to install `surf`.
2. Try again after doing `export NIXPKGS_ALLOW_BROKEN=1` as suggested.
3. Try again after doing `export NIXPKGS_ALLOW_INSECURE=1` as suggested.
4. The build fails because it now can't find webkitgtk-4.0.
5. Fix the build.
6. Run `surf` in a Wayland environment and observe the crash with BadWindow X Error.

### Expected behaviour

I expected that `surf` would continue to be installable after updating from nixpkgs 25.05 to 25.11.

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
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6495.e764fc9a4058`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos`
```

### Notify maintainers

This package is unmaintained.  (I originally mentioned the former maintainer here and then forgot to remove the mention.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508340
