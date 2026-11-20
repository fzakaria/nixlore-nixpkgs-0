From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] androidndkPkgs: 27 -> 30, androidndkPkgs_27: drop, androidndkPkgs_30: init
Date: Fri, 20 Nov 2026 14:23:10 +0000
Message-ID: <590878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590878
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry in advance, i know absolutely nothing about android development and have no idea what i'm doing. this is loosely based on previous prs to touch the same area. my sole motivation here is that ndk r27 is the last remaining dependent of llvm 18 and i want llvm 18 gone. i meant to get this in before the breaking change deadline, but i did not, so oh well.

announcement: https://groups.google.com/g/android-ndk-announce/c/P3UWFg0jdpE
changelog: https://github.com/android/ndk/wiki/Changelog-r30

tl;dr android ndk r30 is the latest release and the new lts, so add it and update the default to r30. also, update the sdk to the latest (37?) as per what i got from https://github.com/NixOS/nixpkgs/pull/434649#discussion_r2281424458.

i have barely tested this and i'm pretty sure it's somewhat broken. `pkgsCross.aarch64-android-prebuilt.stdenv` builds, but `pkgsCross.aarch64-android-prebuilt.hello` fails to build during the `./configure` step. same for `armv7a-android-prebuilt`. i have no idea what exactly is going wrong? seems like autoconf is doing something that doesn't make sense inside the sandbox?
```nix
checking how to run the C preprocessor... /lib/cpp
configure: error: in '/build/hello-2.12.3':
configure: error: C preprocessor "/lib/cpp" fails sanity check
See 'config.log' for more details
```
(i can't see any more useful information in `config.log`)

again, sorry for putting this work on you :( if this is entirely wrong, happy to make whatever fixes i can, but also please feel very free to close this pr and go with something else, or push to this pr and make edits, or whatever else you think necessary.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590878
base-commit: a50d8d76ed978ea428c9f357ec47df9a99b7ea35
