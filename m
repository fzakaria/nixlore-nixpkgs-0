From: "wasdhjklxyz" <wasdhjklxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icloudpd: build with python313
Date: Tue, 14 Jul 2026 17:54:35 +0000
Message-ID: <541894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541894
X-GitHub-Login: wasdhjklxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3` now defaults to 3.14 in unstable, so `icloudpd` is being built against an interpreter [upstream doesn't support](https://github.com/icloud-photos-downloader/icloud_photos_downloader/blob/879c561240d993d748ddb4546f935090502b16d3/pyproject.toml#L13): `requires-python = ">=3.10,<3.14"`

python/cpython#120713 makes `datetime.strftime("%Y")` zero-pad years < 1000 on 3.14 (it was reverted on 3.12/3.13):
```
$ nix shell nixpkgs#python313 -c python -c 'import datetime; print(datetime.datetime(5, 1, 1).strftime("%Y"))'
5
$ nix shell nixpkgs#python314 -c python -c 'import datetime; print(datetime.datetime(5, 1, 1).strftime("%Y"))'
0005
```
icloudpd's default folder structure is `{:%Y/%m/%d}`, so this silently changes on-disk layout for out-of-range EXIF dates and fails `test_creation_date_without_century{,_name_id7}`.

Pinning to `python313Packages` rather than deselecting the tests, since the tests are correctly flagging an unsupported interpreter.

Not covered by #475732, which tracks `python314Packages.*` libraries (icloudpd is a top-level application)

cc @anpin

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541894
base-commit: 2275b61d5369fe609dc0c7d6bbf1e4e12461b00c
