From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iso-image: copy hidden files in copytoram
Date: Sun, 22 Nov 2026 04:25:36 +0000
Message-ID: <591582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591582
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `copytoram` script uses a glob/wildcard in its `cp` command which causes it to skip hidden files at the root of the ISO image. Update the command to include hidden files.

You can test this change as follows:
1. Build the `config.system.build.isoImage` attribute of the system below
2. Boot the resulting ISO with "Copy ISO files to RAM" enabled
3. Run `ls -a /iso`

Prior to this change, `.hiddenFile` and `.hiddenDir` will be missing. With this change, they will be present.

```nix
lib.nixosSystem {
  modules = [
    ({ pkgs, modulesPath, ... }: {
      imports = [ (modulesPath + "/installer/cd-dvd/installation-cd-base.nix") ];
      nixpkgs.hostPlatform = "x86_64-linux";
      isoImage.contents = [
        { source = pkgs.emptyFile; target = ".hiddenFile"; }
        { source = pkgs.emptyDirectory; target = ".hiddenDir"; }
      ];
    })
  ];
}
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591582
base-commit: de19be802e9dedfa6b02eae2fa518ef94fa353bb
