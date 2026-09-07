From: "alvv-z" <alvv-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claws-mail: enable ayatana appindicator backend in the notification plugin
Date: Mon, 07 Sep 2026 20:19:00 +0000
Message-ID: <561013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561013
X-GitHub-Login: alvv-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `libayatana-appindicator` to the notification plugin's deps.

The plugin's only StatusNotifierItem tray backend is compiled in when configure finds `ayatana-appindicator3-0.1`; without it, the backend is silently disabled, while the built-in trayicon uses GtkStatusIcon, which cannot embed on Wayland so claws-mail has no tray icon on Wayland at all. The backend is opt-in at runtime (Notification plugin preferences), so existing setups are unaffected.

Tested on x86_64-linux (Wayland): `ldd` on `notification.so` now links `libayatana-appindicator3`, and the indicator registers as `org.kde.StatusNotifierItem-<pid>` in an SNI tray.

CC @fpletz @ajs124

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561013
base-commit: cf4a43b3ebc687ca7eed2b4cbb26ab597791e434
