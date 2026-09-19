From: "taylorstools" <taylorstools@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dms-shell: install icon to share/icons/hicolor
Date: Sat, 19 Sep 2026 04:03:16 +0000
Message-ID: <564778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564778
X-GitHub-Login: taylorstools
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dms-shell` installs its app icon to `$out/share/hicolor/scalable/apps/danklogo.svg`. That path is missing the `icons/` component, so the file sits outside every XDG icon search path and cannot be resolved by name.

All three desktop entries the package installs declare `Icon=danklogo`, so none of them resolve an icon:

- `com.danklinux.dms.desktop`, matched by `app_id` for the windows the shell spawns (Settings, System Monitor, and Settings' sub-windows). These show no taskbar icon.
- `com.danklinux.dms.notepad.desktop`, handler for `text/plain` and `text/markdown`.
- `dms-open.desktop`, handler for `http`, `https` and `x-scheme-handler/dms`.

Upstream's own `flake.nix` installs to `share/icons/hicolor/scalable/apps/` and is not affected. This is the only occurrence of the mistake in `pkgs/`.

Verified with DankMaterialShell's Running Apps bar widget: before the change the entry falls back to drawing the first letter of the app name, after it the icon renders. All three entries are `NoDisplay=true`, so the icon only ever appears in taskbars and handler dialogs, never in an app menu.

Before:

    $ ls result/share/hicolor/scalable/apps/
    danklogo.svg
    $ ls result/share/icons/
    No such file or directory

After:

    $ ls result/share/icons/hicolor/scalable/apps/
    danklogo.svg

`release-26.05` carries 1.4.6 with the same typo, so the `backport release-26.05` label may be worth adding (I cannot set labels). Impact there is smaller, since 1.4.6 ships only `dms-open.desktop`.

Upstream master has since renamed the key to `Icon=com.danklinux.dms` and added `assets/com.danklinux.dms.svg`. When `dms-shell` moves past that commit, this line should install that file under that name instead.

Disclosure: the diagnosis and this summary were produced with LLM assistance (Claude Code, claude-opus-5), reviewed and verified by me. The commit carries an `Assisted-by:` trailer.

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564778
base-commit: 20b1ddd1aa5ace70c9468305030aa4f9ef79671b
