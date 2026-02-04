From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Wed, 04 Feb 2026 22:21:19 +0000
Message-ID: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libv4l` definition explicitly disables `withUtils` which in its turn disables `withQt`, but without this change the cross-compiled version still pulls in `qtbase` as a build-time dependency:
```
/nix/store/4d39hzhiafjd9a7bhwgx71pf107jam7f-qtwebengine-aarch64-unknown-linux-gnu-5.15.19.drv
└───/nix/store/vqipnyd68wllhxm06aa0a1a57rs4vrsk-ffmpeg-aarch64-unknown-linux-gnu-7.1.3.drv
    └───/nix/store/yp8hidwx2mx1ih08aqqp7pah0dgs3r5h-v4l-utils-aarch64-unknown-linux-gnu-1.32.0.drv
        └───/nix/store/s2bqx6qwch94g60axz84zs6d3cp9sjx2-qtbase-6.10.1.drv
            └───/nix/store/vkw73c46w1lkcx5vl5wa0519scahnadq-qttranslations-6.10.1.drv
                └───/nix/store/5wpq717cais7avynrwvx2p7hhcn51b9w-qttools-6.10.1.drv
                    └───/nix/store/48w6gal7n8r59bnkwiqg8n94l81zvs8x-qtbase-6.10.1.drv
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487060
base-commit: 89860d1b51a0d27f6556cfc456836919d2348dcc
