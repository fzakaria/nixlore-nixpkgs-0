From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: relies on executable names in driconf
Date: Sat, 03 Jan 2026 22:11:12 +0000
Message-ID: <476721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476721
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Mesa ships (for what we care about here) a set of gl_renderer overrides to fix compatibility with some web security frameworks. See https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/38845 / https://gitlab.freedesktop.org/mesa/mesa/-/commit/f912db3f8dc0c0cb8cb2358e6ec79dd03b7a875d.

In some cases, these overrides do not trigger, as our binaries are called differently, due to the use of wrappers.

We should check for which browsers this fails to apply, and then see if `--inherit-argv0` in the wrapper is sufficient, and if not, see if the unwrapped binary can be moved somewhere else so it still works.

We should go through this browser list and verify the workaround does successfully trigger.

On webkit-based browsers, `chrome://gpu` should show a "AGX G13/G14" substring in the `GL_RENDERER` variable
Firefox should, at `about:support` show the same string in the `WebGL {1,2} Driver renderer` variable.
The same can also be tested by visiting https://browserleaks.com/webgl.

## Executables
(see https://gitlab.freedesktop.org/mesa/mesa/-/commit/f912db3f8dc0c0cb8cb2358e6ec79dd03b7a875d#9489c9ba7c9c6e53fb67125374e5c3ff3d141270_1375_1375 for the list of overrides)

 - [x] firefox (needs #476929)
 - [x] firefox-esr (probably fixed by #476929 too, testing)
 - [x] chromium (works)
 - [x] ~~chromium-browser~~ (we only have `google-chrome` and `chromium`)
 - [x] ~~chrome~~ (this is probably `google-chrome`, and there's no `aarch64-linux` binary, see https://issues.chromium.org/issues/40499531)
 - [x] vivaldi-bin (works, even though our wrapper is called `vivaldi`, running with `--inherit-argv0`, but the ran binary is called `vivaldi-bin`?)
 - [x] iceweasel (doesn't exist)
 - [x] epiphany (works)
 - [x] konqueror (`kdePackages.konqueror` works)
 - [x] falkon (`kdePackages.gear.falkon` works)
 - [x] seamonkey (do not exist in nixkpgs)
 - [x] waterfox (do not exist in nixkpgs)

### Steps to reproduce

Run the specified browser on a Asahi Linux machine with NixOS.
Check  `chrome://gpu` or `about:support`, and check what the vendor string says

### Expected behaviour

It should contain "AGX G13/G14", and not "Apple M1" or "Apple M2".

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/flokli/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/flokli/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/flokli/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/flokli/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2fi9912qkvr0s55kviaqq9lxl44ch33r-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476721
