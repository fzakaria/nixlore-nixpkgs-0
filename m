From: "GeniusTechnoMystic" <GeniusTechnoMystic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?firefox-153.0:_Wayland_subsurface_rendering_broken_on_Haswell_H?= =?utf-8?q?D_4600_=E2=80=94_empty/minimal_window_with_no_widgets?=
Date: Wed, 29 Jul 2026 09:05:15 +0000
Message-ID: <547018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547018
X-GitHub-Login: GeniusTechnoMystic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Firefox 153.0 produces a functionally unusable window on Haswell HD 4600 graphics (i7-4702MQ) when running under Wayland. Symptoms:

- Normal launch: The window has no visible UI chrome — cannot view or type in the address bar
- Safe mode (`--safe-mode`): Produces a ~1cm × 1cm window with no widgets whatsoever

The browser is entirely unusable for any task.

Bug report compiled with assistance from an LLM (DeepSeek V4 Flash via Hermes Agent). All findings were manually verified on the affected hardware.

### Steps to reproduce

1. Run NixOS 26.05 (Yarara) with KDE Plasma 6.6.6 on Wayland
2. Install `nixpkgs#firefox` (153.0)
3. Launch Firefox from the desktop launcher or KRunner
4. Observe: blank/invisible window, no functional chrome, cannot interact

### Expected behaviour

Firefox 152.0.6 rendered correctly under Wayland on the same hardware. The window should display the normal browser chrome, address bar, and web content.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

## Environment

- OS: NixOS 26.05 (Yarara)
- Desktop: KDE Plasma 6.6.6, Wayland session
- GPU: Intel Haswell HD 4600 (i7-4702MQ)
- Firefox working: 152.0.6 — nixpkgs revision `4382ed2b7a68` (Jul 16, 2026)
- Firefox broken: 153.0 — nixpkgs revision `f7a2e428f5d7` (Jul 25, 2026)

## Suspected Cause

Firefox 153 includes changes to Wayland subsurface compositing as part of the ongoing GTK4 porting work (bug 1701123). The HD 4600's Mesa driver appears to implement the required Wayland subsurface protocol extensions in a way that Firefox 153's new rendering path cannot handle, producing a zero-dimension subsurface and no visible widgets.

The regression correlates with the Firefox 152.0.6 → 153.0 version bump, which also introduced:

- `::-webkit-scrollbar` pseudo-element support (new CSS scrollbar path)
- Rounded bottom corners enabled by default for GTK desktops
- Updated GTK icon decoder paths (GTK4 preparation)

Any of these could have pulled in a Wayland subsurface rendering change that regressed on older Intel GPUs.

## Additional Context

This is the same hardware constraint that required `ELECTRON_DISABLE_GPU=1` for Electron apps on this machine — the HD 4600 has known compositing limitations that modern Wayland rendering paths increasingly trigger. The Firefox 153 wrapper on nixos-26.05 also added `strictDeps = true` which changed build-time dependency propagation, though `breeze-gtk` is confirmed present in the system closure on the affected system.

## Workaround

Force X11 backend via environment variables:

```
MOZ_ENABLE_WAYLAND=0
GDK_BACKEND=x11
```

On NixOS with Home Manager, this can be set in `home.sessionVariables`:

```nix
home.sessionVariables = {
  MOZ_ENABLE_WAYLAND = "0";
  GDK_BACKEND = "x11";
};
```

Or as a one-shot fix for the current session:

```
systemctl --user import-environment MOZ_ENABLE_WAYLAND GDK_BACKEND
```


### System metadata

[danny@envy:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.18.39-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260727.2f5a153`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-25.11"`
- nixpkgs: `/nix/store/0qgjkdn0xns7h8h19jzhxpvxcsmslk23-source`

### Notify maintainers

@booxter @mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547018
