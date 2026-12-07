From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update nitrokey app2
Date: Mon, 07 Dec 2026 23:14:53 +0000
Message-ID: <598998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598998
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did update the package nitrokey-app2 to the version 2.7.1 as I tried to find a way to solve issue [583987](https://github.com/NixOS/nixpkgs/issues/583987). 

As I do not have the necessary knowledge to solve a problem like this by myself, I used the tool duck.ai. Not only because of this, but also because of [this commit](https://github.com/Nitrokey/nitrokey-app2/commit/f4e0db9fd985311538eb77b1cae1f00daf9e2589) by [Robin](https://github.com/robin-nitrokey) where nitrokey-sdk-py was updated to use new transport implementation, I highly recommend to give this commit a thoughtful review with the knowledge that you have in order to better project the implications of this commit. 


## Things done

Updating the version itself was not difficult, as I just edited the version number from 2.5.2 to 2.7.1 in package.nix after cloning nixpkgs. When trying to build the package with a `nix build .#nitrokey-app2`, I got the right Hash after deleting the old one.
 
Since this didn't solve the underlying issue of nitrokey-app2 being able to set a pin for a nitrokey, I needed to dig deeper and after commit 1 I was able to open and to recognize a connected nitrokey and commit 2 was the patch to be able to change pin successfully of connected nitrokey.

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598998
base-commit: dcd491bea01d0dcfd9113175d58f3fccfb470e25
