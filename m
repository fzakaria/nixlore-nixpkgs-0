From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: need supported way to disable self-updates
Date: Wed, 27 May 2026 02:16:29 +0000
Message-ID: <524665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524665
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beeper Desktop currently needs Nixpkgs to patch minified JS to prevent the app from downloading or prompting for self-updates.

Nixpkgs installs Beeper from the Linux AppImage, so updates should come through Nix rather than the app replacing itself. We currently pass `--no-update`, patch `auto_update_disabled`, patch `executeDownload`, and hide the About-page update status. This has worked, but it is brittle because the relevant code is minified. It already broke once and produced invalid JS:

https://github.com/NixOS/nixpkgs/pull/484180

@slice, you helped us reason through the logging issue in #486164. Do you know if there is a supported way to disable Beeper Desktop self-updates for distro packages?

The ideal fix would be one stable interface, for example:

- a CLI flag like `--disable-updates`
- an env var like `BEEPER_DISABLE_UPDATES=1`
- a config key that disables both automatic and user-triggered update checks/downloads
- making the existing `--no-update` flag fully disable the updater on Linux

If none of those exists today, is there a less brittle file or setting we should patch than `resources/app/build/main/main-entry-*.mjs`?

Prior context: #401086, #401415, #484180, #486164.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524665
