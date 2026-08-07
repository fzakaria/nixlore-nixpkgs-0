From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mposplit: init at v0.1
Date: Fri, 07 Aug 2026 05:11:38 +0000
Message-ID: <550088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550088
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mposplit` is a very simple program that splits `.mpo` files into multiple JPEGs. MPO is a common format for older 3D cameras (Fujifilm Real 3D W1, Ricoh CX5, Nintendo 3DS, etc), and (to my knowledge) there is no program in nixpkgs that can correctly split or display these files.

Example MPO files for testing: [MPOs.zip](https://github.com/user-attachments/files/30813786/MPOs.zip)

You can also make an MPO by adapting the following bash script:
```bash
cat orig1.jpg > final.mpo
printf '\0' >> final.mpo
cat orig2.jpg >> final.mpo
```
Note that this only works for EXIF JPEG files. JPEGs using JFIF metadata can't be converted using this method.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/550088
base-commit: 6c931f0e7f963bc6d3acc4c259faa1762056f620
