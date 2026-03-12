From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libphonenumber: downgrade deprecated-declarations errors to warnings
Date: Thu, 12 Mar 2026 17:16:24 +0000
Message-ID: <499321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499321
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~libphonenumber pins a specific abseil version that does not match the one we use. This leads to breakage with the update to `abseil-cpp_202601` on staging-next. Example resulting build failure: https://hydra.nixos.org/build/323941412~~

~~We could patch this instead, but given upstream libphonenumber explicitly [pins its own abseil](https://github.com/google/libphonenumber/blob/db1e15b24fb0f6bd236c5c47f1350252c8301986/cpp/CMakeLists.txt#L109-L115
), and abseil considers this an LTS release, pinning doesn't seem inappropriate.~~

Upstream libphonenumber uses an abseil version version that has a different declaration of `absl::MutexLock`, leading to warnings about using a deprecated declaration in new versions.

Failing build logs: https://hydra.nixos.org/build/323941412/nixlog/3

In order to bypass this without abseil version proliferation, we downgrade these warnings to errors.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499321`
Commit: `87dab9762d54d7118b15f0a555188c54d7792f2a`

### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools

  :white_check_mark: 89 packages built:

- adapta-gtk-theme
- almanah
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- calls
- calls.devdoc
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- geary
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-flashback
- gnome-notes
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- kdePackages.kdepim-addons
- kdePackages.kdepim-addons.debug
- kdePackages.kdepim-addons.dev
- kdePackages.kdepim-addons.devtools
- kdePackages.kitinerary
- kdePackages.kitinerary.debug
- kdePackages.kitinerary.dev
- kdePackages.kitinerary.devtools
- kdePackages.plasma-dialer
- kdePackages.plasma-dialer.debug
- kdePackages.plasma-dialer.dev
- kdePackages.plasma-dialer.devtools
- kdePackages.spacebar
- kdePackages.spacebar.debug
- kdePackages.spacebar.dev
- kdePackages.spacebar.devtools
- libphonenumber
- libphonenumber.dev
- lomiri.lomiri
- lomiri.lomiri-history-service
- lomiri.lomiri-history-service.dev
- lomiri.lomiri-session
- lomiri.lomiri-telephony-service
- marble-shell-theme
- matrix-gtk-theme
- mmsd-tng
- mojave-gtk-theme
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- themechanger
- tokyonight-gtk-theme
- valent
- vimix-gtk-themes

### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools

  :white_check_mark: 89 packages built:

- adapta-gtk-theme
- almanah
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- calls
- calls.devdoc
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- geary
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-flashback
- gnome-notes
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- kdePackages.kdepim-addons
- kdePackages.kdepim-addons.debug
- kdePackages.kdepim-addons.dev
- kdePackages.kdepim-addons.devtools
- kdePackages.kitinerary
- kdePackages.kitinerary.debug
- kdePackages.kitinerary.dev
- kdePackages.kitinerary.devtools
- kdePackages.plasma-dialer
- kdePackages.plasma-dialer.debug
- kdePackages.plasma-dialer.dev
- kdePackages.plasma-dialer.devtools
- kdePackages.spacebar
- kdePackages.spacebar.debug
- kdePackages.spacebar.dev
- kdePackages.spacebar.devtools
- libphonenumber
- libphonenumber.dev
- lomiri.lomiri
- lomiri.lomiri-history-service
- lomiri.lomiri-history-service.dev
- lomiri.lomiri-session
- lomiri.lomiri-telephony-service
- marble-shell-theme
- matrix-gtk-theme
- mmsd-tng
- mojave-gtk-theme
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- themechanger
- tokyonight-gtk-theme
- valent
- vimix-gtk-themes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499321
base-commit: 1da88f870c4f746ef8ab9d9a8d491656af5f9637
