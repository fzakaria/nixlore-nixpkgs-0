From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] digital: fix update check
Date: Sun, 11 Oct 2026 12:17:24 +0000
Message-ID: <572788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572788
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digital compares the version from its manifest to the tag name returned by https://api.github.com/repos/hneemann/Digital/releases/latest:

* https://github.com/hneemann/Digital/blob/v0.31/src/main/java/de/neemann/digital/gui/release/ReleaseInfo.java
* https://github.com/hneemann/Digital/blob/v0.31/src/main/java/de/neemann/digital/gui/release/CheckForNewRelease.java

nixpkgs currently sets this to the package version, but this is missing the `v` prefix from the tag, causing Digital to show a new version popup on first launch.

Digital stores whether or not it has already shown this popup, so if you've launched Digital v0.31 before you need to delete `~/.java/.userPrefs/dig/rev/prefs.xml`.

You can verify these changes using the following commands:
```shell
$ curl -LO https://github.com/hneemann/Digital/releases/download/v0.31/Digital.zip
$ unzip Digital.zip
$ unzip -c Digital/Digital.jar META-INF/MANIFEST.MF | grep Build-SCM-Revision
Build-SCM-Revision: v0.31
$ nix build github:NixOS/nixpkgs/2bbf70a5cf0f167026872b2f53a7ab709f11fbfa#digital
$ unzip -c result/share/java/Digital.jar META-INF/MANIFEST.MF | grep Build-SCM-Revision
Build-SCM-Revision: 0.31
$ nix build github:jackwilsdon/nixpkgs/2628ab642fb29e98a8ecf224cf64983258aab8a9#digital
$ unzip -c result/share/java/Digital.jar META-INF/MANIFEST.MF | grep Build-SCM-Revision
Build-SCM-Revision: v0.31
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572788
base-commit: d1b87da7fcf15f2fee0e6cb94dee562ebb767b67
