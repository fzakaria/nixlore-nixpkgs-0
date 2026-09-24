From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audacious: GTK backend disabled (-Dgtk=false) drops 16 plugins; upstream GTK UI is still maintained
Date: Thu, 24 Sep 2026 04:57:29 +0000
Message-ID: <566392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566392
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

nixpkgs builds audacious with the Qt backend only:

- `pkgs/by-name/au/audacious-bare/package.nix` passes `-Dgtk=false`
- `pkgs/by-name/au/audacious-plugins/package.nix` passes `-Dgtk=false`

Upstream's meson defaults are `qt=true` **and** `gtk=true`, so nixpkgs is the side
deviating from the upstream default. The only knob currently exposed is `withPlugins`
(`pkgs/top-level/all-packages.nix`): there is no way to get GTK without an override.

Disabling GTK costs **16 plugins**. Diffing the output of the stock `audacious-plugins`
against a 4.6.1 build with `-Dgtk=true`:

- `General`: `albumart`, `aosd`, `filebrowser`, `gtkui`, `hotkey`, `lyrics-gtk`,
  `playback-history`, `playlist-manager`, `search-tool`, `skins`, `statusicon`
- `Effect`: `ladspa`
- `Visualization`: `blur_scope`, `cairo-spectrum`, `gl-spectrum`, `vumeter`

(`skins` here is the Winamp-skinned GTK interface, distinct from `skins-qt`, which we
do ship.)

## Why the original rationale looks stale

GTK was dropped in https://github.com/NixOS/nixpkgs/pull/93240 (2020), which said:

> Since version 4.0.0, the Qt version is the default. Development of the GTK version
> seems to have ceased: "new features will only be added to the Qt UI going forward".
> I've therefore combined the `audacious` and `audaciousQt5` packages, so that we only
> have `audacious` with Qt.

(The literal `-Dgtk=false` came later, with the meson port in
https://github.com/NixOS/nixpkgs/pull/185165; the Qt6 port in
https://github.com/NixOS/nixpkgs/pull/324857 kept it.)

Upstream's GTK interface has kept receiving commits well past 4.0, frequently in
lockstep with the Qt one:

- `eec367c5` (2026-05-31) gtkui: Fix slider knob click behavior with GTK 3
- `d07e1fe1` (2026-05-02) gtkui/qtui/skins: Allow sorting playlist entries by bitrate
- `e16e9f86` (2026-04-07) playback-history: Add menu item to gtkui/skins
- `d8d91d15` (2026-02-16) gtkui: Support file creation/modification dates
- `4610fe28` (2026-02-24) Bump GTK 3 version requirement to 3.24

`libaudgui` — the GTK counterpart to `libaudqt` (built only when `gtk` is enabled, per
`src/meson.build`; it links `gtk_dep` directly, `src/libaudgui/meson.build:56`) — is
likewise still maintained. It is also exactly what the missing plugins listed above link
against, which is why they all disappear together.

## Enabling GTK would not change the default interface

I expected this to be the blocker, but it is not. When both `USE_QT` and `USE_GTK` are
compiled in, `aud_init()` picks the mainloop from the config key `use_qt`, which
defaults to TRUE:

- `src/libaudcore/config.cc:45` — `"use_qt", "TRUE"` in `core_defaults[]`
- `src/libaudcore/runtime.cc:305` — under `#if defined(USE_QT) && defined(USE_GTK)`,
  `if (aud_get_bool("use_qt")) aud_set_mainloop_type(MainloopType::Qt);`

So a build with both backends still starts in the **Qt** interface by default. GTK stays
opt-in, via `audacious --gtk` (the `--gtk` / `--qt` flags only exist when both backends
are compiled — `src/audacious/main.cc:96`) or via the toggle in the Qt preferences
window (`libaudqt/prefs-window-qt.cc:223`).

## Cost

Measured on x86_64-linux with 4.6.1:

- closure size: **+1.72 MiB** (`audacious` +863 KiB, `audacious-plugins` +899 KiB)
- new build inputs: `gtk3` (both packages) and `json-glib` (plugins — required by
  `lyrics-gtk`; without it meson fails with
  `src/lyrics-gtk/meson.build:1:16: ERROR: Dependency "json-glib-1.0" not found`)
- `vgmstream` is rebuilt as a dependent of `audacious-bare`

## Working recipe

I have been running this overlay on a NixOS 26.11 machine since 2026-09-24 without
problems (`--gtk` starts the GTK interface, the 16 plugins above load, `ldd` reports no
missing libraries):

```nix
audacious-bare = prev.audacious-bare.overrideAttrs (old: {
  buildInputs = old.buildInputs ++ [ prev.gtk3 ];
  mesonFlags = [ "-Dgtk=true" "-Dbuildstamp=NixOS" ];
});
audacious-plugins = prev.audacious-plugins.overrideAttrs (old: {
  buildInputs = old.buildInputs ++ [
    prev.gtk3
    prev.json-glib # required by lyrics-gtk
  ];
  mesonFlags = [ "-Dgtk=true" ];
});
```

Both packages have to be switched together — they share the plugin ABI, so changing only
one produces a mismatch.

## Suggestion

Drop `-Dgtk=false` from both packages and let the upstream default apply.

Costs 1.72 MiB of closure and two build inputs; does not change which interface users
get by default.

@thiagokokada — you are a listed maintainer and the author of #185165, which is where
`-Dgtk=false` was introduced. Does the "GTK development has ceased" reasoning still
stand today?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566392
