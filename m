From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openshot-qt: fix GTK dialogs, export presets, and Wayland identity
Date: Mon, 05 Oct 2026 11:51:47 +0000
Message-ID: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenShot on GNOME/Wayland has three desktop integration failures: Import Files aborts because `org.gtk.Settings.FileChooser` is unavailable, the export target/profile/quality menus are empty because Qt cannot load their SVG icons, and running windows appear as Python with a generic icon.

This change:

- Passes GTK and Qt wrapper arguments through the Python application wrapper, and includes Qt SVG plugins. This makes the native file chooser's schemas available and allows export presets to populate.
- Keeps initialized export defaults when a project contains saved empty target, profile, or quality selections (`-1`). Projects saved during the missing-plugin failure otherwise restore those empty selections and invalid codec/dimension settings even after installing the plugin fix.
- Corrects `setDesktopFile` to Qt's `setDesktopFileName`, associating Wayland windows with `org.openshot.OpenShot.desktop` and its installed name and icon.

Upstream source patches (submitted as drafts):

- [OpenShot #6176: recover saved export settings with empty selections](https://github.com/OpenShot/openshot-qt/pull/6176).
- [OpenShot #6175: fix desktop entry identity for Wayland windows](https://github.com/OpenShot/openshot-qt/pull/6175).

The GTK schema and Qt SVG plugin wrapper changes are Nix packaging fixes and remain here. Both bundled source patches link their corresponding upstream PR in the package expression. The upstream patches apply to current OpenShot `develop`; their descriptions disclose AI assistance and the limits of validation.

Validation:

- Equivalent fixes were built and deployed on x86_64-linux using nixpkgs `6b5e5b7a6631f065bf6908986990b37d845f847f` (OpenShot's April snapshot, with a separate FFmpeg compatibility override that is not included here).
- A native Qt/GTK file chooser under Wayland selected a file without crashing. Launcher-environment probes show the GTK schema missing before the fix and available after it.
- The installed presets and valid codecs were present, but an SVG resource produced a null `QIcon` without the plugin path; adding the SVG plugin made it load. The export dialog subsequently populated its menus and completed a 30-frame H.264/AAC MP4 export.
- Using an affected project's saved export settings in a separate Wayland test process reproduced invalid selections with the first plugin-only fix. With recovery enabled, selections remained valid and a short MP4 export completed. The original project and media were not modified by the test.
- `WAYLAND_DEBUG=1` confirms the fixed application sends `xdg_toplevel.set_app_id("org.openshot.OpenShot")`; Qt's `desktopFileName()` also returns that ID. The matching desktop entry and icon are installed.
- Both source patches apply to the July snapshot used by this PR. Patched Python syntax passes; a temporary isolated regression probe confirms each empty required selection preserves defaults while valid saved settings still restore.
- Nix evaluation, `nixfmt`, and `git diff --check` pass.
- The earlier full build against this PR's nixpkgs base was blocked by an existing `libopenshot` dependency failure in `CVTracker.cpp`/Abseil headers (`std::partial_ordering`, `std::strong_ordering`, and `std::weak_ordering` not declared). That dependency is unchanged, and a full build of the expanded PR has not been completed.

AI disclosure: OpenAI Codex (GPT-6) assisted with diagnosis, implementation, commit messages, this PR description, and temporary validation scripts (GTK schema/icon probes, isolated export/Wayland identity tests, and the saved-settings regression probe). Every commit includes `Assisted-by: OpenAI Codex (GPT-6)`. This remains a draft for human review before it is marked ready.

## Things done

- Built on platform (full build remains blocked as described above):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files in the current-master build.
- [x] Formatting and whitespace checks pass.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) for a draft contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570485
base-commit: 2917de87766a9bc2ba538f38ede0ae930d8f3f36
