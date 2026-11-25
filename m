From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rakazo: init at 0.16.0
Date: Wed, 25 Nov 2026 08:10:47 +0000
Message-ID: <592919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592919
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [Rakazo](https://rakazo.com), a desktop client for a self-hosted Rakazo AI-teammate server. Upstream ships Linux only as an AppImage (`x86_64`), so the package wraps it with `appimageTools.wrapType2`.

- Wraps the official `Rakazo-0.16.0.AppImage`; the hash matches the release's `SHA256SUMS`.
- Installs the 1024×1024 icon bundled in the AppImage and generates a launcher entry, because `wrapType2` installs neither and the AppImage's own `.desktop` file is not usable as-is.
- `extraPkgs`: `libnotify`, `libva`, `xdg-utils`. The AppImage/Steam base already provides gtk3, nss, libgbm, libxkbcommon, alsa-lib, at-spi2-core and libsecret.
- Disables the bundled updater with the upstream-supported `RAKAZO_DISABLE_AUTO_UPDATE=1`, exported from the FHS profile.
- Adds a maintainer entry for `@yswtrue` in a separate commit.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - launched the wrapped Electron app in a Wayland session;
  - connected it to a self-hosted server over HTTPS through a Cloudflare Tunnel;
  - `desktop-file-validate` passes on the generated entry;
  - verified `/etc/profile` in the FHS root contains the auto-update switch.
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. (no dependents)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [Reviewing contributions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#reviewing-contributions).

## Note

With the updater disabled, version bumps come from Nix rather than in-place self-updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592919
base-commit: 5556d588303656d0a5db46c0e544bd8b9b6f86ac
