From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notesnook: Fix .desktop file
Date: Fri, 21 Aug 2026 05:14:11 +0000
Message-ID: <554927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554927
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/531795 updated Notesnook, its app icon no longer appears in the Gnome app launcher.

I compared the `.desktop` file across generations and found that the `Exec` line is now `AppRun`, which is supposed to be replaced when installed by the derivation.
```console
$ diff -u  /nix/var/nix/profiles/system-{137,138}-link/etc/profiles/per-user/km/share/applications/notesnook.desktop
--- /nix/var/nix/profiles/system-137-link/etc/profiles/per-user/km/share/applications/notesnook.desktop	1969-12-31 17:00:01.000000000 -0700
+++ /nix/var/nix/profiles/system-138-link/etc/profiles/per-user/km/share/applications/notesnook.desktop	1969-12-31 17:00:01.000000000 -0700
@@ -1,12 +1,13 @@
 [Desktop Entry]
 Name=Notesnook
-Exec=notesnook
+Exec=AppRun %U
 Terminal=false
 Type=Application
 Icon=notesnook
 StartupWMClass=Notesnook
-X-AppImage-Version=3.3.21
+X-AppImage-Version=3.4.5
 Comment=Your private note taking space
+MimeType=x-scheme-handler/nn;x-scheme-handler/nn;
 Categories=Office;
```
The upstream .desktop file removed the ` --no-sandbox` arg so the `substituteInPlace` pattern doesn't match and is silently ignored.

This updates the pattern and switches to `replace-fail` so it will be caught if changed again in the future.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/554927
base-commit: 7405af504bc8a73406aea2f15401087426a11e73
