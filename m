From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Thu, 24 Jul 2025 19:12:00 +0000
Message-ID: <428135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds [xapp-thumbnailers](https://github.com/linuxmint/xapp-thumbnailers), a collection of thumbnail generators for GTK-based desktop environments that supports a variety of file types.

The `enabledThumbnailers` argument allows selecting which thumbnailers to include, with the default being “all except the RAW thumbnailer”. I excluded the RAW thumbnailer from the default list of thumbnailers for now because it requires `dcraw`, which is currently marked as vulnerable in nixpkgs.

The thumbnailer binaries can be tested on files of the respective formats using variations of the following command:
```bash
xapp-<format>-thumbnailer -i <input_file> -o <output_file> -s <size>
```
I found ffmpeg to be particularly useful when testing different audio formats.

I also tested a subset of the thumbnailers directly in [Nautilus](https://apps.gnome.org/Nautilus/). If you test any of the thumbnailers in a file manager, make sure to clear your thumbnail cache first.

@donovanglover You requested this package in #269256 a while ago, so maybe this is of interest to you.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428135
base-commit: 127b5b1862914dc7284822ba6c3c3f660c8f1585
