From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Wed, 08 Oct 2025 14:56:41 +0000
Message-ID: <440720.c3381967623@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3381967623
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I want an ACK on f74e2242efe036afc12f1760a0a82e609cec6cec :joy: . The commit is [unreleased upstream](https://github.com/GNOME/libpeas/commit/73e25b6059d2fdc090a3feb8341ff902c3ec0d16) and it looks like only Fedora [lands that](https://src.fedoraproject.org/rpms/libpeas1/blob/rawhide/f/73e25b6059d2fdc090a3feb8341ff902c3ec0d16.patch) and Arch just [disabled](https://gitlab.archlinux.org/archlinux/packaging/packages/pygobject/-/issues/3#note_256714) python3 loader. It looks like we mostly need to visit every libpeas1 revdeps (for usages of GIRepository), though I think most of the fix are either [trivial](https://github.com/NixOS/nixpkgs/commit/b060aab050be4b2f37d7585d19150f740dc047e3) or already fixed somewhere:

- [ ] pkgs/applications/audio/pragha/default.nix (builds without fix)
- [x] pkgs/applications/networking/mailreaders/astroid/default.nix
- [ ] pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix (libpeas2 port pending)
- [ ] pkgs/by-name/bu/budgie-desktop/package.nix (libpeas2 port pending)
- [ ] pkgs/by-name/bu/budgie-user-indicator-redux/package.nix (libpeas2 port pending)
- [ ] pkgs/by-name/bu/budgie-systemmonitor-applet/package.nix (libpeas2 port pending)
- [ ] pkgs/by-name/di/diodon/package.nix (builds without fix)
- [x] pkgs/by-name/en/endeavour/package.nix
- [x] pkgs/by-name/en/entangle/package.nix
- [x] pkgs/by-name/eo/eog/package.nix
- [ ] pkgs/by-name/ge/geary/package.nix (builds without fix)
- [ ] pkgs/by-name/ge/gedit/package.nix (builds without fix)
- [x] pkgs/by-name/gi/gitg/package.nix
- [ ] pkgs/by-name/gn/gnome-pomodoro/package.nix (builds without fix)
- [ ] pkgs/by-name/gt/gtkd/package.nix (builds without fix)
- [ ] pkgs/by-name/mi/microdnf/package.nix (builds without fix)
- [ ] pkgs/by-name/pi/pitivi/package.nix (builds without fix)
- [x] pkgs/by-name/rh/rhythmbox/package.nix
- [x] pkgs/by-name/to/totem/package.nix
- [x] pkgs/by-name/xe/xed-editor/package.nix
- [x] pkgs/by-name/xv/xviewer/package.nix
- [x] pkgs/desktops/mate/eom/default.nix
- [x] pkgs/desktops/mate/pluma/default.nix
