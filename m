From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Sun, 23 Aug 2026 10:20:03 +0000
Message-ID: <555707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build and update package
```
cloudcompare> /build/source/qCC/ccRasterizeTool.cpp: In static member function 'static bool ccRasterizeTool::ExportGeoTiff(const QString&, const ExportBands&, ccRasterGrid::EmptyCellFillOption, const ccRasterGrid&, const ccBBox&, unsigned char, double, ccGenericPointCloud*, int)':
cloudcompare> /build/source/qCC/ccRasterizeTool.cpp:1326:53: error: invalid conversion from 'CSLConstList' {aka 'const char* const*'} to 'char**' [-fpermissive]
cloudcompare>  1326 |         char** papszMetadata = poDriver->GetMetadata();
cloudcompare>       |                                ~~~~~~~~~~~~~~~~~~~~~^~
cloudcompare>       |                                                     |
cloudcompare>       |                                                     CSLConstList {aka const char* const*}
cloudcompare> /build/source/qCC/ccRasterizeTool.cpp: In member function 'void ccRasterizeTool::generateASCIIMatrix() const':
```
switch to qt6 and fix test

Changes: https://github.com/CloudCompare/CloudCompare/compare/49dbbb662f296c7780aae717897c85b3cb3764ed...be1fdb0fd05ec42d6922d7f18b22aab71c168ad6

Fixes https://github.com/NixOS/nixpkgs/issues/553490

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555707
base-commit: b3431be0330e581cb692374dad26a54d4f99ab14
