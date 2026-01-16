From: "kim366" <kim366@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] orca-slicer: 2.3.1 -> 2.3.2
Date: Fri, 16 Jan 2026 20:15:42 +0000
Message-ID: <480799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480799
X-GitHub-Login: kim366
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

I have built orca-slicer 2.3.2-dev nightly rev 7bab2c2785cced6d9f9f0548ace9a9ade30336ca. As 2.3.2 is not yet released yet, I want to share my work so that it can be built upon when 2.3.2 eventually releases.

Several changes were required due to updated dependencies:
- It seems that since `boost_187`, the long deprecated `boost:async::io_service` has been removed. I have provided a patch to migrate to the now preferred `boost::async::io_context`. This will eventually have to be done upstream. Updating to even more recent boost versions should not require any changes.
- The CMake variable `LIBNOISE_LIBRARY` was renamed to `LIBNOISE_LIBRARY_RELEASE`
- Some required image loading functionality in OpenCV was apparently moved into `opencv_imgcodecs`, so I added it in the already existing patch

This builds and runs successfully on nixpkgs fb7944c166a3b630f177938e478f0378e64ce108.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480799
base-commit: 6ba42f5b4cb83bc570344f54514febbb40987389
