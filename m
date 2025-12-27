From: "Sw3d15h-F1s4" <Sw3d15h-F1s4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] everforest-gtk-theme: 0-unstable-2025-10-15 -> 0-unstable-2025-10-23
Date: Sat, 27 Dec 2025 04:36:57 +0000
Message-ID: <474498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474498
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package updated to latest commit from 2025-10-23.

I changed the installPhase because as it was the package didn't actually build anything and the theme didn't work. The theme now works, I've tested it using Home Manager with the following example config:
```nix
gtk = {
    enable = true;
    theme = {
        package = pkgs.everforest-gtk-theme;
        name = "Everforest-Dark";
    };
    iconTheme = {
        package = pkgs.everforest-gtk-theme;
        name = "Everforest-Dark";
    };
};
```
I disabled the `fixupPhase` because it seems like the build would hang indefinitely during this phase. I don't think it is necessary either since its mostly CSS files being produced.

This is my second PR (and the first one didn't go anywhere) so if I'm doing something wrong, I'm sorry and please let me know! I want to improve!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474498
base-commit: 4eec65df50d796a8fd9c146a09b5007916ce376b
