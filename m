From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doublecmd: look up icon themes and MIME types in XDG_DATA_DIRS
Date: Mon, 23 Nov 2026 21:03:37 +0000
Message-ID: <592261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592261
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look up icon themes and MIME globs in XDG_DATA_DIRS.

Double Commander hardcodes /usr/share/icons, /usr/share/pixmaps and
/usr/share/mime, which do not exist on NixOS, so the icon theme is not
found and it falls back to its own theme (and, as reported in #277556,
shows question marks for known file types). Use the XDG data directories
(XDG_DATA_DIRS), which Double Commander already uses elsewhere through
GetSystemDataDirs.

What changes:

- the icon theme base directory list is built from XDG_DATA_DIRS (`icons`
  and `pixmaps` of each entry) instead of hardcoded /usr/share and
  /usr/local/share paths
- the MIME globs are read from every `<XDG data dir>/mime/` instead of
  only /usr/share/mime/
- the patch is applied on Linux only, since I could not test other platforms

The legacy lookup of loose pixmaps in /usr/share/pixmaps (also in
upixmapmanager.pas) is left unchanged.

Partially addresses #277556 (icons). Based on an idea from a patch
proposed there by @harvii.

Tested on x86_64-linux: the icon theme is found and loaded, and file type
icons are shown.

AI disclosure: this change and the text of this description were prepared
with the help of Claude (Sonnet 5.5). I read the diff, built it and tested
it as described above. I am not an expert in Pascal, so a close look at
that part of the patch is very welcome.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592261
base-commit: 3fb62dd3cee1fdc73826748a6194dbb52eaa4ccf
