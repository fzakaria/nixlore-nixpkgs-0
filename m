From: "NONPLAYT" <NONPLAYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] divinemc: init at 26.2
Date: Mon, 20 Jul 2026 17:06:14 +0000
Message-ID: <543912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543912
X-GitHub-Login: NONPLAYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds **DivineMC**, a multi-functional fork of the Purpur Minecraft server focused on server flexibility and optimization - https://github.com/BX-Team/DivineMC. DivineMC's API exposes a direct download URL and SHA-256 for every build, so the derivation fetches by URL/hash directly instead of reconstructing URLs, and update script never has to download a JAR file to hash it. The API also reports the minimum Java version per Minecraft version, so each derivation automatically selects the smallest headless JDK.

The package lives entirely in `pkgs/by-name/di/divinemc`, so that [it can be merged by `nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-merge-pull-requests-yourself) in the future. `package.nix` resolves the latest version out of `versions.json` and is what `pkgs.divinemc` points at; `versions.nix` builds every version the API still serves and is exposed as `pkgs.divinemcServers` from `all-packages.nix`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543912
base-commit: 308a676716fc0fec0520e768647ed75fa75f9ee3
