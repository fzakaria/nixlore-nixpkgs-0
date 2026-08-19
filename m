From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Pantheon 9 packaging
Date: Wed, 19 Aug 2026 17:18:17 +0000
Message-ID: <554381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554381
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary

This is a tracking issue for packaging **Pantheon 9** (elementary OS's desktop shell) in nixpkgs. Pantheon 9 brings a significant set of updates across the shell, core apps, and supporting libraries compared to what's currently packaged.

WIP work is happening on a fork here:
👉 https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon

This issue is meant to coordinate review, track outstanding package updates, and surface blockers before opening PRs against master.

# Pantheon 9: Packaging Status

> **Last updated:** Friday, 30 October 2026
> **Repository:** [`amz-x/nixpkgs`](https://github.com/amz-x/nixpkgs)
> **Tracking branch:** [`nixos-unstable-pantheon`](https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon)
> **Commit:** [`3dd4b1d` — unstable/pantheon: 2026-10-30](https://github.com/amz-x/nixpkgs/commit/3dd4b1dd134c3a422dcb45e8e297ab5d706f25b4)
> **Base:** nixpkgs `31ecbac` (2026-10-27)
> **Previous status:** [`9de382a` — unstable/pantheon: 2026-10-08](https://github.com/amz-x/nixpkgs/commit/9de382acbbcf7e751615f781f55ee7144b93454d)
> **Overall status:** 🧪 Pre-release, built from unstable sources, but stable in daily use

---

## Table of Contents

- [Overview](#overview)
- [What Changed Since 2026-10-08](#what-changed-since-2026-10-08)
- [Status Legend](#status-legend)
- [Summary](#summary)
- [Core Components](#core-components)
  - [Mutter 50.6](#mutter-506)
  - [GNOME Settings Daemon 50.1](#gnome-settings-daemon-501)
  - [Gala](#gala)
  - [Greeter](#greeter)
  - [Wingpanel 9](#wingpanel-9)
  - [Wingpanel Indicators](#wingpanel-indicators)
  - [Switchboard (System Settings)](#switchboard-system-settings)
  - [Session, Onboarding and Shortcut Overlay](#session-onboarding-and-shortcut-overlay)
- [Applications](#applications)
- [Services](#services)
- [Theming and Artwork](#theming-and-artwork)
- [Libraries](#libraries)
- [Third-Party and Shared Packages](#third-party-and-shared-packages)
- [Added and Removed Packages](#added-and-removed-packages)
- [NixOS Module Changes](#nixos-module-changes)
- [Lock Screen, Suspend and Resume](#lock-screen-suspend-and-resume)
- [Screen Brightness](#screen-brightness)
- [Variable Refresh Rate (VRR)](#variable-refresh-rate-vrr)
- [NixOS VM Test](#nixos-vm-test)
- [Known Limitations](#known-limitations)
- [Testing and Feedback](#testing-and-feedback)

---

## Overview

This document tracks the packaging state of the Pantheon 9 desktop environment in nixpkgs.

> [!NOTE]
> **Stable in daily use, despite the unstable packages.** Almost every package on this branch is built from an **unstable git reference** (versioned as `X.Y.Z-unstable-YYYY-MM-DD`), not from a tagged upstream release. Even so, the desktop as a whole is now **quite stable**: login, lock, suspend and resume, the panel and indicators, System Settings and the core apps all work reliably, and the VM test covers these paths.
>
> The "unstable" label describes where the source comes from, not how the desktop behaves. Upstream can still change any of these components without notice, so a future rebase may break something. The packages are marked `# nixpkgs-update: no auto update` so the update bot does not revert them to the last tag.

The branch is kept as a single commit on top of `nixos-unstable` and rebased for each status update. The work covers five areas:

1. **Platform:** Pantheon on **Mutter 50.6** and **GNOME Settings Daemon 50.1**, with a pure Wayland session started by LightDM.
2. **GTK4 port:** Wingpanel 9, all of its indicators and the Greeter built against GTK4.
3. **Stability:** crash, memory-leak and focus fixes across the shell and apps, with a large set of AppCenter memory fixes in this update.
4. **Features:** brightness control through Gala, Remote Desktop in Sharing settings, a GTK4 Privacy indicator, and per-display VRR switching.
5. **Testing:** a much broader NixOS VM test.

---

## What Changed Since 2026-10-08

**Highlights**
- **Suspend and resume fixed:** after resuming, the lock screen now reliably brings up the greeter and accepts the password. The Greeter no longer drops a password typed while fingerprint authentication is still waiting on the reader, and moving the mouse now wakes the lock screen, not just a key press. A new VM test covers suspend, resume and unlock. See [Lock Screen, Suspend and Resume](#lock-screen-suspend-and-resume).
- **Screen brightness works again** through a new Gala `BrightnessManager` D-Bus interface, used by the Power indicator and the Power settings page. Mutter 49+ removed the GNOME Settings Daemon backlight interface they relied on.
- **Remote Desktop (RDP)** page in Sharing settings, backed by `gnome-remote-desktop`.
- **New Privacy indicator**, ported to GTK4, that shows which apps use the camera or microphone.
- **AppCenter:** 10 new patches fixing memory leaks, a crash and thread-safety bugs, plus glibc allocator tuning. Memory use stays flat at about 775 MB during browsing instead of growing to 1.4 GB.
- **Wayland session fixes:** LightDM now passes a valid TTY to logind for Wayland sessions, and the VM test checks that no X server runs.

**Platform**
- Mutter **50.5 → 50.6**. The custom VRR mode patch and the popup grab patch were **dropped**; Mutter now carries only an upstream accessibility fix.
- **VRR is now fullscreen only** (upstream behaviour). The Display plug keeps its per-display VRR switch but no longer has the *VRR Mode* dropdown.

**Patches dropped** (not carried in this commit)
- Mutter: `add-variable-refresh-rate-mode.patch`, `allow-subprocess-client-popup-grabs.patch`
- Gala: `fix-background-container-shutdown-crash.patch`, `fix-shell-window-unredirect-leak.patch`, `fix-modal-window-focus.patch`
- Greeter: `fix-repeated-activate-window-leak.patch`
- Mail: `libcamel-3.57.1.patch` (the new upstream revision builds without it)
- Keyboard settings: `hide-onscreen-keyboard-settings.patch`
- Parental controls: two upstream fetchpatches for its config path

**Patches added**
- Gala: 7 · Greeter: 1 · Wingpanel: 2 · Keyboard, Power and Privacy indicators: 4 · AppCenter: 10 · Dock: 3 · Monitor: 3 · Videos: 2 · Files, Terminal, Notifications: 1 each · Power and Sharing settings: 1 each · Zeitgeist: 1 · LightDM: 1

**Packages**
- Added: `pantheon.wingpanel-indicator-privacy`
- Removed: `pantheon.elementary-print-shim` (abandoned upstream)
- No longer in the commit: `optimizer`
- Several apps now start from the upstream **9.0.0** tags that landed in nixpkgs: Calculator, Camera, Maps, Music, Screenshot, Videos and Captive Network Assistant.

---

## Status Legend

| Symbol | Meaning |
|:---:|---|
| ✅ | Tagged upstream release, no downstream patches |
| 🩹 | Downstream patches applied |
| 🧪 | Built from an unstable git reference |
| 🆕 | New package on this branch |
| ⚠️ | Known issues remain |

---

## Summary

| Component | Version on branch | nixpkgs base | Patched | Status |
|---|---|---|:---:|:---:|
| Mutter | 50.6 | 48.7 (`mutter48`) | Upstream fix | 🩹 |
| GNOME Settings Daemon | 50.1 | 48.1 (`gnome-settings-daemon48`) | NixOS patches | 🩹 |
| Gala | 8.6.2-unstable-2026-10-29 | 8.6.2 | 7 patches | 🧪 🩹 |
| Greeter | 8.1.2-unstable-2026-10-28 | 8.1.2-unstable-2025-01-12 | 4 patches | 🧪 🩹 |
| Wingpanel | 8.0.4-unstable-2026-10-29 | 8.0.4 | 3 patches | 🧪 🩹 |
| Wingpanel indicators | various, 2026-09-12 to 2026-10-20 | various | 5 indicators | 🧪 🩹 |
| Switchboard | 8.0.3-unstable-2026-10-29 | 8.0.3 | Plugs path | 🧪 🩹 |
| AppCenter | 8.4.0-unstable-2026-10-23 | 8.4.0 | 10 patches | 🧪 🩹 |
| Mail | 8.0.1-unstable-2026-10-25 | 8.0.1 | No | 🧪 |
| Files | 7.3.3-unstable-2026-10-26 | 7.3.3 | Yes | 🧪 🩹 |
| Icons | 9.0.0-unstable-2026-10-30 | 9.0.0 | No | 🧪 |
| Granite 9 | git `bdff1e6` (2026-10-29) | — | No | 🧪 🆕 |
| Granite 7 | 7.8.1 | 7.8.1 | Yes | 🩹 |
| Granite 6 | 6.x | 6.x | Yes | 🩹 |

---

## Core Components

### Mutter 50.6

The GNOME compositor library that Gala is built on. The package moved from `mutter48` to `mutter50`, and the Pantheon scope uses `pkgs.mutter50`.

**Status:** 🩹 One upstream patch

**Patches:**
- **clutter/seat: Fix ptr-a11y-timeout marshallers:** upstream fix, fetched from [GNOME/mutter!5435](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5435).

**Dropped since 2026-10-08:**
- `add-variable-refresh-rate-mode.patch`, so VRR outside fullscreen is no longer available
- `allow-subprocess-client-popup-grabs.patch`, the fix for the Applications menu not opening from the keyboard ([elementary/wingpanel#726](https://github.com/elementary/wingpanel/issues/726))

**Packaging changes:**
- `libmutter` API version 16 → 18
- New dependencies: `libadwaita`, `libepoxy`, `libglycin`, `dbus-python` (for `gdctl`)
- Installed tests enabled (`-Dinstalled_tests=true`)

### GNOME Settings Daemon 50.1

Background services for display, power, input and other system settings. The package moved from `gnome-settings-daemon48` to `gnome-settings-daemon50`.

**Status:** 🩹 Existing NixOS patches only

**Changes:**
- Carries over `add-gnome-session-ctl-option.patch` and `fix-paths.patch`
- Dependencies updated for GNOME 50: drops `gtk3`, `libwacom`, `libxslt` and the docbook tooling; adds `cups`, `fontconfig`, `libx11`, `libxfixes`, `systemdLibs`
- Uses `wrapGAppsNoGuiHook`, since the daemon no longer uses GTK

> [!NOTE]
> GNOME 50's settings daemon no longer provides the backlight interface. Brightness now goes through Gala; see [Screen Brightness](#screen-brightness).

### Gala

Pantheon's window manager and compositor. It also runs the login screen (see [Greeter](#greeter)).

**Status:** 🧪 🩹 Unstable git reference (`ba04811`, 2026-10-29), 7 patches

**Patches:**
- **`feature-desktop-integration-close-window.patch`:** adds a D-Bus method to close a window, used by the Dock's new *Close All Windows* action. Rebased from [elementary/gala#2202](https://github.com/elementary/gala/pull/2202).
- **`feature-brightness-manager.patch`:** adds a `BrightnessManager` D-Bus interface to replace the backlight interface Mutter 49+ removed ([elementary/gala#2916](https://github.com/elementary/gala/pull/2916)).
- **`fix-background-manager-guard-missing-actors.patch`:** guards against background actors that don't exist yet ([elementary/gala#2960](https://github.com/elementary/gala/pull/2960)).
- **`fix-close-panel-popovers-on-background-click.patch`:** clicking the wallpaper now closes open panel popovers.
- **`fix-osk-input-purpose-while-disabled.patch`:** stops sending the input purpose to the on-screen keyboard daemon while it's disabled, which hit an assertion.
- **`fix-background-blur-redraw-loop.patch`:** the blur effect queued a repaint on every third frame, so the dock was re-blurred on unrelated frames. It now repaints the whole actor only after a partial repaint.
- **`fix-lock-screen-pointer-activity.patch`:** the lock screen hides the cursor, so pointer events never reached it and only a key press brought up the greeter. It now watches for any input through the idle monitor, as GNOME Shell's screen shield does.

**Dropped since 2026-10-08:** the background container shutdown crash fix, the shell window unredirect leak fix, and the modal window focus fix.

**Packaging changes:**
- New dependencies: `accountsservice`, `glycin-loaders`, `lcms2`, `libxi`, `libxkbcommon`, `libxslt`
- `glycin-loaders` added to `XDG_DATA_DIRS` so background images can be loaded

### Greeter

The LightDM login screen for Pantheon.

**Status:** 🧪 🩹 Unstable git reference (`1ea8276`, 2026-10-28), 4 patches

**Architecture:** the greeter has no compositor of its own. LightDM starts Gala with `GALA_SESSION_TYPE=greeter`, and Gala launches Wingpanel, the greeter session manager, the login UI and the settings daemon. The session file uses Gala's full store path so it doesn't depend on `PATH`.

**Patches:**
- **`fix-duplicate-user-cards-leak.patch`:** user cards were re-added every time AccountsService reported a user, duplicating every card and leaking the old ones.
- **`fix-hardcode-fallback-background.patch`:** points the fallback wallpaper at the Nix store instead of `/usr/share/backgrounds` ([elementary/greeter#360](https://github.com/elementary/greeter/issues/360)).
- **`fix-sysconfdir-install.patch`:** fixes the install path of LightDM's configuration file.
- **`fix-password-before-prompt.patch`:** a password entered before LightDM asked for it (for example while `pam_fprintd` was still waiting on the fingerprint reader after resume) was dropped by LightDM, leaving the password field disabled for good. The greeter now keeps it and sends it once the prompt arrives ([elementary/greeter#849](https://github.com/elementary/greeter/issues/849)).

**Dropped since 2026-10-08:** `fix-repeated-activate-window-leak.patch`. The two path patches were renamed with a `fix-` prefix.

**Packaging changes:** GTK4 (`wrapGAppsHook4`, `gtk4`, `libadwaita`, `granite7`); new dependencies `accountsservice`, `lcms2`, `libxkbcommon`.

### Wingpanel 9

The top panel.

**Status:** 🧪 🩹 Unstable git reference (`7a3cb89`, 2026-10-29), 3 patches

**Patches:**
- **`feature-lock-state-interface.patch`:** exposes the Caps Lock and Num Lock state for the Keyboard indicator, which can't track it on Wayland because the panel never has keyboard focus.
- **`fix-indicators.patch`:** the NixOS indicator path patch, renamed from `indicators.patch`.
- **`fix-close-indicator-on-escape.patch`:** indicator popovers stopped closing on Escape after upstream #740; the panel window now closes the open indicator.

**Changes:**
- Ported to **GTK4** and **Granite 7**
- Indicators are loaded from `lib/wingpanel-9`
- Builds against Mutter directly, which pulls in a large set of graphics, input and X11 libraries

### Wingpanel Indicators

All indicators are on unstable git references and ported to GTK4. Upstream renamed most repositories from `wingpanel-indicator-*` to `panel-*`.

| Indicator | Upstream repository | Version on branch | Changes |
|---|---|---|---|
| Applications menu | `applications-menu` | 8.0.4-unstable-2026-10-29 | Bumped |
| Bluetooth | `panel-bluetooth` | 8.0.0-unstable-2026-10-19 | Creates the schemas directory before install |
| Date & Time | `panel-datetime` | 2.4.2-unstable-2026-09-12 | `fix-paths.patch` dropped |
| Keyboard | `panel-keyboard` | 2.4.2-unstable-2026-09-15 | 🩹 Lock state fix (below); `fix-paths.patch` for *Show Keyboard Layout* |
| Network | `panel-network` | 8.0.1-unstable-2026-09-12 | Bumped |
| Night Light | `panel-nightlight` | 2.1.3-unstable-2026-09-12 | Bumped |
| Notifications | `panel-notifications` | 7.1.1-unstable-2026-10-20 | 🩹 `fix-initial-dnd-icon.patch` |
| Power | `panel-power` | 8.0.2-unstable-2026-10-19 | 🩹 Brightness and always-show patches (below) |
| Privacy | `wingpanel-indicator-privacy` | 0-unstable-2026-09-22 | 🆕 🩹 Ported to GTK4 (below) |
| Quick Settings | `quick-settings` | 1.4.0-unstable-2026-09-22 | `hide-onscreen-keyboard-settings.patch` dropped |
| Sound | `panel-sound` | 8.0.3-unstable-2026-10-18 | Creates the schemas directory before install |
| Accessibility | — | — | **Removed**, abandoned upstream |

**Indicator patches:**
- **Keyboard: `fix-wayland-lock-state.patch`:** Caps Lock and Num Lock only updated after the panel was clicked. The state now comes from the compositor through Wingpanel ([elementary/panel-keyboard#130](https://github.com/elementary/panel-keyboard/issues/130)).
- **Notifications: `fix-initial-dnd-icon.patch`:** shows the Do Not Disturb icon correctly when DND is already on at login.
- **Power: `feature-gala-brightness-manager.patch`:** controls brightness through Gala's `BrightnessManager` ([elementary/panel-power#301](https://github.com/elementary/panel-power/pull/301)).
- **Power: `feature-always-show-indicator.patch`:** shows the indicator even without a battery or backlight, so desktops can switch power profiles. In that case the popover shows only the power modes, under a header.
- **Power: `fix-paths.patch`:** launches `gnome-power-statistics` from the store when a device is clicked.
- **Privacy: `feature-port-to-gtk4.patch`:** upstream is still GTK3, which current Wingpanel can't load. The port also replaces `bamf` (X11 only) and `lsof` with reading `/proc`, and maps camera users to apps through their systemd app scope.

### Switchboard (System Settings)

**Status:** 🧪 🩹 Unstable git reference (`27e7582`, 2026-10-29)

**Changes:**
- Upstream repository renamed from `elementary/switchboard` to `elementary/settings`
- `fix-plugs-path-env.patch` rebased; plugs are still loaded from `SWITCHBOARD_PLUGS_PATH`
- **User Accounts** plug (`switchboard-plug-useraccounts`) in the default plug set

**Plugs:**

| Plug | Version on branch | Changes |
|---|---|---|
| About | 8.2.3-unstable-2026-10-24 | Bumped |
| Applications | 8.3.0-unstable-2026-10-11 | Bumped |
| Bluetooth | 8.0.2-unstable-2026-10-24 | Bumped |
| Date & Time | 8.1.0-unstable-2026-10-27 | Bumped |
| Desktop (pantheon-shell) | 8.3.0-unstable-2026-09-22 | Bumped |
| Display | 8.0.3-unstable-2026-10-27 | 🩹 VRR switch (see [VRR](#variable-refresh-rate-vrr)) |
| Keyboard | 8.1.1-unstable-2026-10-27 | `hide-onscreen-keyboard-settings.patch` dropped; keeps `fix-hide-install-unlisted-engines-button.patch` (the button tries to install packages with apt) |
| Mouse & Touchpad | 8.1.0-unstable-2026-10-24 | Bumped |
| Network | 8.2.0-unstable-2026-10-24 | Bumped |
| Notifications | 8.0.1-unstable-2026-10-24 | Bumped |
| Online Accounts | 8.0.2-unstable-2026-10-24 | Bumped |
| Parental Controls | 8.0.1-unstable-2026-10-24 | Upstream config path fetchpatches dropped; installs a systemd user unit |
| Power | 8.1.0-unstable-2026-10-27 | 🩹 `feature-gala-brightness-manager.patch` ([elementary/settings-power#301](https://github.com/elementary/settings-power/pull/301)) |
| Printers | 8.0.2-unstable-2026-10-24 | Bumped |
| Security & Privacy | 8.0.2-unstable-2026-09-03 | Bumped |
| Sharing | 8.0.3-unstable-2026-10-27 | 🩹 Remote Desktop page (below) |
| Sound | 8.0.3-unstable-2026-10-27 | Bumped |
| User Accounts | 8.0.1-unstable-2026-10-26 | 🆕 |
| Wacom | 8.0.2-unstable-2026-09-22 | Bumped |

**Sharing: `feature-remote-desktop.patch`:** adds a Remote Desktop page backed by `gnome-remote-desktop` (RDP), ported from [elementary/settings-sharing#60](https://github.com/elementary/settings-sharing/pull/60). The page creates a TLS certificate with `openssl` (patched to its store path) and starts the server with `grdctl`. It only appears when `gnome-remote-desktop` is installed.

### Session, Onboarding and Shortcut Overlay

- **Session settings** (`10e8d30`, 2026-09-15): `fix-no-autostart.patch` rebased onto upstream's GNOME Settings Daemon version check.
- **Default settings** (`915d1a0`, 2026-10-13): bumped.
- **Onboarding** (`70962d1`, 2026-10-20): bumped; builds with Granite 9.
- **Shortcut overlay** (`3e8b0d1`, 2026-10-28): builds with Granite 9 from upstream; the Granite 9 patch is no longer needed.

---

## Applications

| Application | Version on branch | Notes |
|---|---|---|
| AppCenter | 8.4.0-unstable-2026-10-23 | 🩹 10 patches and allocator tuning (below) |
| Calculator | 9.0.0-unstable-2026-10-13 | |
| Calendar | 8.0.2-unstable-2026-10-27 | |
| Camera | 9.0.0-unstable-2026-10-12 | |
| Code | 8.4.0-unstable-2026-10-26 | |
| Contacts | 0.0.0-unstable-2026-08-17 | 🆕 |
| Dock | 8.3.3-unstable-2026-10-28 | 🩹 3 patches (below) |
| Feedback | 8.1.1-unstable-2026-10-27 | Builds with Granite 9 |
| Files | 7.3.3-unstable-2026-10-26 | 🩹 Activation token patch; forces `SHELL=/bin/sh` for its pkexec helper |
| Icon Browser | 8.1.0-unstable-2026-10-12 | |
| Mail | 8.0.1-unstable-2026-10-25 | libcamel 3.57.1 patch no longer needed; builds with `gtk4` |
| Maps | 9.0.0-unstable-2026-10-22 | |
| Monitor | 8.0.1-unstable-2026-10-28 | 🩹 3 patches (below) |
| Music | 9.0.0-unstable-2026-10-14 | |
| Photos | 8.0.2-unstable-2026-10-19 | |
| Screenshot | 9.0.0-unstable-2026-10-12 | |
| Sideload | 6.3.1-unstable-2026-10-03 | |
| Tasks | 6.3.3-unstable-2026-10-14 | |
| Terminal | 8.1.0-unstable-2026-10-19 | 🩹 `fix-new-tab-existing-window.patch` |
| Videos | 9.0.0-unstable-2026-10-28 | 🩹 2 patches (below) |

**AppCenter patches:**
- **`fix-screenshot-branding-leak.patch`:** every screenshot widget and its full-size image was kept alive forever by a closure on the Granite settings singleton.
- **`fix-page-reference-cycles.patch`:** closed app pages were never freed because of reference cycles through their own children.
- **`fix-content-loaded-twice.patch`:** stops the description and screenshots from loading again when a page is re-shown.
- **`fix-load-screenshots-on-main-thread.patch`:** screenshot widgets were created on a worker thread, which GTK doesn't support; they now load asynchronously on the main thread.
- **`fix-skip-video-only-screenshots.patch`:** skips video-only screenshots instead of passing empty URLs.
- **`fix-flatpak-null-operation-error.patch`:** fixes a crash when libflatpak reports an operation error with no error object, for example an update that can't be resolved while offline.
- **`fix-hidden-progressbar-animation-leak.patch`:** a progress bar's shimmer animation on a hidden page leaked megabytes per second in GTK while idle; the animation is disabled.
- **`fix-flatpak-transaction-leak.patch`:** Flatpak transactions were never freed, leaking about 7.5 MB (the Flathub summary) on every app page visit.
- **`fix-category-view-leak.patch`:** every visited category page, with hundreds of app rows and icons, stayed in memory (about 35 MB each).
- **`fix-runtime-updates-flatpak-casts.patch`:** opening *Runtime Updates* printed thousands of assertion warnings to the journal.
- **Allocator tuning:** sets `GLIBC_TUNABLES` so glibc returns freed memory to the system. In testing, memory stayed at about 775 MB instead of growing from 680 MB to 1.4 GB.

**Dock patches:**
- **`feature-close-all-windows.patch`:** adds *Close All Windows* to the launcher context menu ([elementary/dock#344](https://github.com/elementary/dock/pull/344); needs the matching Gala patch).
- **`feature-systemd-scope.patch`:** launches apps in their own systemd scope ([elementary/dock#464](https://github.com/elementary/dock/pull/464), reworked to address review comments). This also covers D-Bus-activated and middle-click launches.
- **`fix-animatable-widget-allocation.patch`:** fixes allocation warnings when animations start before the first layout.

**Monitor patches:**
- **`feature-increase-log-chunk-size.patch`:** loads 2,000 log entries at a time instead of 200.
- **`fix-log-missing-priority-crash.patch`:** journal entries without a priority no longer crash the log view.
- **`fix-storage-usage.patch`:** counts used space on LUKS and LVM volumes on NVMe drives.

**Other app patches:**
- **Files: `feature-launch-context-activation-token.patch`:** apps launched from Files now get an activation token, so *Open in > Terminal* brings Terminal to the front.
- **Terminal: `fix-new-tab-existing-window.patch`:** fixes a regression from elementary/terminal#1019 where `-w`/`-t` stopped adding a tab to an open window, so *Open in > Terminal* did nothing.
- **Videos: `fix-settings-popover-autohide.patch`:** the settings popover stopped closing on outside clicks after the audio or subtitle dropdown was used.
- **Videos: `fix-escape-closing-popovers-quitting.patch`:** Escape quit the app, even right after closing a popover or clearing the search. It now leaves fullscreen or goes back to the library.

---

## Services

| Service | Version on branch | Notes |
|---|---|---|
| Bluetooth daemon | 1.1.0-unstable-2026-10-28 | Installs a systemd user unit, now started by the NixOS module |
| Captive network assistant | 9.0.0-unstable-2026-10-14 | |
| Contractor | 0.3.5-unstable-2026-08-25 | Uses the `io.elementary.Contractor` D-Bus name |
| GeoClue agent | 1.0.6-unstable-2023-04-11 | Moved to the latest upstream commit |
| Notifications | 8.1.2-unstable-2026-10-28 | 🩹 `fix-close-button-dark-icon.patch`: close button was dark on a black background in dark mode |
| Polkit agent | 8.1.0-unstable-2026-10-19 | |
| Settings daemon | 8.5.0-unstable-2026-10-29 | |
| XDG desktop portal | 8.2.0-unstable-2026-10-28 | |

---

## Theming and Artwork

| Package | Version on branch | Notes |
|---|---|---|
| Icons | 9.0.0-unstable-2026-10-30 | Dangling calendar symlink workaround dropped (fixed upstream) |
| GTK stylesheet | 8.2.2-unstable-2026-10-20 | |
| Redacted script font | 5.1.0-unstable-2026-05-06 | Built with Meson; fixes a dangling fontconfig symlink caused by Nix's relative `sysconfdir` |
| Sound theme | 1.1.0-unstable-2026-10-03 | |
| Wallpapers | 8.0.0-unstable-2026-10-03 | |

---

## Libraries

Granite is elementary's companion library for Pantheon apps. Several major versions ship side by side so that older apps keep working.

| Library | Attribute | Status | Notes |
|---|---|:---:|---|
| Granite 9 | `pantheon.granite9` | 🧪 🆕 | GTK4, git `bdff1e6` (2026-10-29). Used by Feedback, Onboarding, Shortcut overlay and Icons |
| Granite 7 | `pantheon.granite7` | 🩹 | GTK4, 7.8.1. Patched for Contractor's RDNN rename |
| Granite 6 | `pantheon.granite` | 🩹 | GTK3. Patched for Contractor's RDNN rename |
| live-chart | `pantheon.live-chart` | 🧪 | 2.0.0-unstable-2026-09-23 |
| pantheon-wayland | `pantheon.pantheon-wayland` | 🧪 | 1.1.0-unstable-2026-04-24 |

**Contractor RDNN patch** ([elementary/granite#1051](https://github.com/elementary/granite/pull/1051)): Contractor renamed its D-Bus name from `org.elementary.Contractor` to `io.elementary.Contractor` ([elementary/contractor#41](https://github.com/elementary/contractor/pull/41)). Without this patch, apps using Granite 6 or 7 lose actions such as **Compress** and **Extract Here** in Files.

---

## Third-Party and Shared Packages

| Package | Version on branch | Notes |
|---|---|---|
| LightDM | nixpkgs version | 🩹 Upstream fix ([ubuntu/lightdm#483](https://github.com/ubuntu/lightdm/pull/483)): uses `/dev/ttyN` and the session's VT as `PAM_TTY` for Wayland sessions; logind previously rejected the session |
| Zeitgeist | nixpkgs version | 🩹 `fix-thread-safety.patch`: database reads on a shared thread pool corrupted the heap of in-process clients such as the Applications menu |
| Pantheon Tweaks | 2.6.0 (nixpkgs) | Adds `appstream` |
| Namarupa indicator | 0-unstable-2026-10-28 | Uses the [`amz-x/wingpanel-indicator-namarupa`](https://github.com/amz-x/wingpanel-indicator-namarupa) fork with Granite 7; shows StatusNotifierItem (AppIndicator) tray icons |

---

## Added and Removed Packages

**Added:**
- `pantheon.elementary-contacts`
- `pantheon.granite9`
- `pantheon.switchboard-plug-useraccounts`
- `pantheon.wingpanel-indicator-privacy` (new in this update, and in the default indicator set)

**Removed:**
- `pantheon.wingpanel-indicator-a11y`: abandoned upstream (added 2026-09-13)
- `pantheon.elementary-print-shim`: abandoned upstream (added 2026-10-28)

Both now throw an error with a removal notice.

**Renamed:**
- `mutter48` → `mutter50`
- `gnome-settings-daemon48` → `gnome-settings-daemon50`

**No longer on the branch:**
- `optimizer`

---

## NixOS Module Changes

**`services.desktopManager.pantheon`:**
- Enables an input method by default (`i18n.inputMethod` with `ibus`), used by Gala, the Keyboard indicator and the Keyboard settings.
- Adds `elementary-bluetooth-daemon` to the session and starts its `io.elementary.bluetooth` user service. The panel indicator only writes the setting; this daemon applies it to the adapters.
- Adds `gnome-remote-desktop` to the session path when `services.gnome.gnome-remote-desktop.enable` is set, so the Sharing settings can find its schema and show the Remote Desktop page.
- Starts `pantheon-parental-controls-client` as a systemd user service, which replaces its XDG autostart file upstream.

**`services.xserver.displayManager.lightdm.greeters.pantheon`:**
- Adds `pantheon.elementary-greeter` to `environment.systemPackages`. Gala, running as the greeter's compositor, launches `io.elementary.greeter` and `io.elementary.greeter-session-manager` by name.

---

## Lock Screen, Suspend and Resume

When the session is locked, Gala shows a black shield. On user activity, or on resume from suspend, Gala asks LightDM for a fresh greeter session, and the user unlocks there.

Two fixes in this update make that flow work after suspend:

| Component | Patch | Problem fixed |
|---|---|---|
| Greeter | `fix-password-before-prompt.patch` | After resume, `pam_fprintd` can still be waiting on the fingerprint reader when the user types a password. LightDM dropped that early password, and the password field stayed disabled, so the session could not be unlocked |
| Gala | `fix-lock-screen-pointer-activity.patch` | Moving the mouse did not wake the lock screen; only a key press brought up the greeter |

The NixOS VM test now suspends the machine, checks that the session locks and a new greeter appears on resume, and unlocks it (see [NixOS VM Test](#nixos-vm-test)).

---

## Screen Brightness

Mutter 49 and later removed the GNOME Settings Daemon backlight interface that Pantheon used for brightness. This update replaces it:

| Layer | Component | Change |
|---|---|---|
| Compositor | Gala | New `BrightnessManager` D-Bus interface |
| Panel | Power indicator | Brightness slider uses Gala's interface |
| Settings | Power plug | Brightness setting uses Gala's interface |

---

## Variable Refresh Rate (VRR)

VRR lets the display match its refresh rate to the rate at which frames are rendered, which reduces tearing and stutter in games and video.

> [!IMPORTANT]
> Since this update, VRR is available **only for fullscreen windows**, which is Mutter's upstream behaviour. The Mutter patch that added an *All windows* mode, and the Display plug's *VRR Mode* dropdown, were dropped.

| Layer | Component | Change |
|---|---|---|
| Compositor | Mutter 50.6 | Upstream VRR: active while a fullscreen window is the scanout candidate |
| User interface | Switchboard Display plug | Per-display VRR switch |

**Display plug: `feature-add-variable-refresh-rate-switch.patch`:**
- Adds a **Variable Refresh Rate** switch on VRR-capable monitors, which swaps between the fixed and variable version of the current mode
- Lists only refresh rates of the selected kind
- Keeps variable modes out of display mirroring

**Requirements:**
- A VRR-capable display (FreeSync, G-Sync Compatible or VESA Adaptive-Sync)
- A GPU and driver that support VRR under Wayland

---

## NixOS VM Test

The Pantheon VM test ([`nixos/tests/pantheon.nix`](https://github.com/amz-x/nixpkgs/blob/nixos-unstable-pantheon/nixos/tests/pantheon.nix)) boots a full Pantheon session in a virtual machine and checks that the main components work.

**Run it with:**
```bash
nix-build -A nixosTests.pantheon
```

**Test setup:**
- `virtualisation.memorySize` raised from 2047 to 2048 MB, since up to three Gala instances can run at once (greeter, session, and a fresh greeter while unlocking)
- `services.gnome.gnome-remote-desktop.enable = true` and `pkgs.freerdp` added for the Remote Desktop subtest

**Subtests:**

| Subtest | What it checks | |
|---|---|---|
| Greeter | Waits for `io.elementary.greeter` (now spawned by Gala) and clicks the password box at the new position | Updated |
| Wayland session | The user session is `Type=wayland`, `Desktop=pantheon-wayland`, started by LightDM with a valid `ttyN`, and no `Xorg` process runs | 🆕 New |
| Contractor | **Extract Here** and **Compress** appear in the Files context menu and work through Contractor's D-Bus API and File Roller | Added 2026-10-08 |
| Open in Terminal | *Open in > Terminal* from Files adds a tab in the target folder to a running Terminal, and Terminal comes to the front with that tab selected | 🆕 New |
| Remote Desktop | Opens Sharing settings, turns on Remote Desktop, sets a password, confirms the RDP server listens on port 3389 and accepts the right password with FreeRDP (and rejects a wrong one), then turns it off | 🆕 New |
| Lock screen | Locks through `org.gnome.ScreenSaver.Lock` and checks `GetActive` returns `true` | Added 2026-10-08 |
| Unlock | Moving the **mouse** (not a key press) brings up the fresh greeter, then the password is entered | Updated |
| Suspend and resume | Runs `systemctl suspend`, then checks the session is locked and that Gala asked LightDM for a new greeter session, and the greeter shows the user | 🆕 New |
| Unlock after resume | Enters the password on the greeter and checks the session is unlocked (`GetActive` returns `false`) and the greeter exits | 🆕 New |

**Screenshots:** `greeter`, `files_extract_menu`, `files_compress_menu`, `file_roller_compress`, `files_open_in_terminal`, `terminal_here`, `remote_desktop_enabled`, `locked`, `unlocking`, `resumed`, `unlocked_after_resume`, `desktop`.

> [!NOTE]
> The VM can't really sleep (virtio-fs doesn't support suspend, so the kernel aborts it), but logind still sends the `PrepareForSleep` signals that Gala locks and unlocks on, so the suspend and resume path is exercised.

**Current result:** `TODO` (passing / failing, and on which architectures)

---

## Known Limitations

- Most packages track **unstable git references**. The current desktop is stable, but a future rebase onto newer upstream commits may break builds or behaviour.
- **VRR is fullscreen only** now that the Mutter VRR mode patch is dropped.
- The Applications menu may again fail to open from the keyboard (Alt+F2 or Super) now that the Mutter popup grab patch is dropped ([elementary/wingpanel#726](https://github.com/elementary/wingpanel/issues/726)).
- Granite 9 is built from git and still reports itself as `7.8.1-unstable`; there is no Granite 9 release yet.
- Gala has no in-session unlock UI; unlocking goes through a new LightDM greeter session.
- Suspend is tested in a VM where the kernel aborts the actual sleep; real hardware suspend should still be checked by hand.
- The Greeter's fallback background is **hardcoded** to a store path as a workaround.
- The Privacy indicator relies on a large downstream GTK4 port; upstream is still GTK3.
- Most patches listed here are **downstream only**; the ones with an upstream PR link are pending upstream review unless noted.

---

## Testing and Feedback

When reporting an issue, please include:

1. The package name and the exact git commit or version
2. The `nixos-unstable-pantheon` commit you built from
3. Your GPU, driver and display model (especially for VRR or brightness issues)
4. Steps to reproduce the problem
5. Relevant logs, for example:
   ```bash
   journalctl -b --user | grep -iE 'gala|mutter|wingpanel|appcenter'
   ```

cc @NixOS/pantheon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554381
