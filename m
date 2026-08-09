From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 09 Aug 2026 15:12:26 +0000
Message-ID: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates spice-gtk to 0.43 and splits it into two packages.

- Unfortunately upstream has not published a tarball yet. I reached out to them a while ago but haven't gotten a response yet, so I think we should just switch to gitlab pull for now.
- I decided to split the package into a variant without the GTK 3 widget and one with GTK 3. For all new apps the GTK 3 widgets are useless, as GTK 3 is legacy. The Glib components on their own are still useful to implement a GTK 4 SPICE display on top of them, like [rdw](https://gitlab.gnome.org/malureau/rdw) does. My app Field Monitor uses that and I'm pretty sure all other current consumers of spice-gtk will either do the same in their GTK 4 migration or switch to something else entirely.
  - This is consistent with what Fedora and Debian do (though it's possible those also ship spice-gtk without spice-glib, haven't checked that)
- The package switched to gi-docgen for docs. The `withIntrospection` is compatibility for cross-compilation, I took this approach from other places where we use gi-docgen.
- added myself as maintainer

edit: No idea why GitHub is being silly and not displaying the move properly on the "Files" tab, but it is recorded correctly in d6d9df203da9a61ac913c9e4eccfd9478815b42e. Sorry about that.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550821
base-commit: 599c7643ca8c0c92df9604195604174d87ab7947
