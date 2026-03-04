From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Wed, 04 Mar 2026 19:05:14 +0000
Message-ID: <496652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/slhck/compress-pptx
Changelog: https://github.com/slhck/compress-pptx

Description: Compress a PPTX or POTX file, converting all PNG/TIFF images to JPEGs.

## Things done

I tested the basic functionality of compression (including audio and video).

I'm not entirely sure about:
```nix
  # Not sure here. uv-build is a Python dependency, so should be correct?
  build-system = [ uv-build ];
  # nativeBuildInputs = [ uv-build ];

  # Better with a patch or just submit an upstream PR?
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace 'uv_build>=0.8.14,<0.9.0' 'uv_build>=0.8.14,<1.0.0'
  '';
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496652
base-commit: b794c071aaa705bc2145fa967fc7e00b19af5621
