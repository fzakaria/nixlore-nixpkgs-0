From: "eduardofortesr" <eduardofortesr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mactahoe-gtk-theme: init at 2026-05-24
Date: Sun, 24 May 2026 20:28:13 +0000
Message-ID: <523756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523756
X-GitHub-Login: eduardofortesr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

A new GTK theme package: `mactahoe-gtk-theme`, by [vinceliuice](https://github.com/vinceliuice/MacTahoe-gtk-theme). It is a macOS Tahoe-like sibling of the already-packaged `whitesur-gtk-theme` (same upstream author, same build/install style), so this package closely mirrors that one for consistency.

It exposes the upstream `install.sh` variants (`alt`, `color`, `opacity`, accent `theme`, `scheme`), the wallpaper bundle, and the optional GNOME Shell tweaks (`iconVariant`, `panelOpacity`, `panelHeight`, `smallerFont`, `noShadow`, `normalAppsButton`) as Nix arguments. Setting any of the shell options automatically triggers `--shell` in the installer.

The two `substituteInPlace` calls for `sudo` and `MY_HOME` mirror those in `whitesur-gtk-theme` verbatim. A third patch hard-pins `SHELL_VERSION=48` because `gnome-shell` is not available inside the sandbox; this is documented inline together with a TODO to eventually derive the value from `pkgs.gnome-shell.version`.

Adds a maintainer entry for `eduardofortesr` (myself).

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages: please use \`nix-shell -p nixpkgs-review --run "nixpkgs-review pr"\`
  - Verified locally with two builds:
    - default arguments (GTK only)
    - \`override { iconVariant = "apple"; panelOpacity = "45"; smallerFont = true; }\` (triggers \`--shell\`, exercising the SCSS path and the \`SHELL_VERSION\` patch)
- [x] Tested, as applicable:
  - [x] \`nix-build -A mactahoe-gtk-theme\` from this branch
  - [x] Theme applied successfully on a live GNOME 49 session (used as my daily-driver theme for ~2 weeks via an out-of-tree copy of this package)
- [x] Tested compilation of all packages that depend on this change using \`nix-shell -p nixpkgs-review --run "nixpkgs-review wip"\` (n/a — leaf package, no reverse dependencies yet)
- [x] Determined the impact on package closure size — leaf theme package, comparable to other vinceliuice themes
- [x] Ensured that relevant documentation is up to date
- [x] Fits CONTRIBUTING.md

## Notes for reviewers

- The \`SHELL_VERSION=48\` pin is the only meaningful deviation from the \`whitesur-gtk-theme\` template. Happy to follow up with a follow-up PR that derives it from \`gnome-shell.version\` if that's preferred over the inline TODO.
- Wallpaper bundle (\`MacTahoe-day.jpeg\` / \`MacTahoe-night.jpeg\` + the XML descriptor) is installed under \`\$out/share/backgrounds/mactahoe/\` and can be disabled with \`withWallpapers = false\`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523756
base-commit: db1afdd80869a08217dff49fb27f11b537e3e6ac
