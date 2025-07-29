From: "vikrtd" <vikrtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filebot: fix mediainfo
Date: Tue, 29 Jul 2025 17:21:32 +0000
Message-ID: <429413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429413
X-GitHub-Login: vikrtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filebot portable package has bundled libmediainfo.so that doesn't work on nix.
```
$ filebot -script fn:sysinfo
FileBot 5.1.7 (r10514)
JNA Native: 7.0.0
MediaInfo: java.lang.UnsatisfiedLinkError: Unable to load library 'mediainfo':
/nix/store/kzn464bjw21ljh0lcm2z8lggykhgldi9-curl-8.14.1/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/z3ql4nfnbnyjh9qm93agxbm6rg4p1526-filebot-5.1.7/opt/lib/Linux-x86_64/libmediainfo.so)
/nix/store/kzn464bjw21ljh0lcm2z8lggykhgldi9-curl-8.14.1/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/z3ql4nfnbnyjh9qm93agxbm6rg4p1526-filebot-5.1.7/opt/lib/Linux-x86_64/libmediainfo.so)
Native library (linux-x86-64/libmediainfo.so) not found in resource path (/nix/store/z3ql4nfnbnyjh9qm93agxbm6rg4p1526-filebot-5.1.7/opt/jar/filebot.jar)
```
This PR has the following changes during install
- Copy only platform specific libs
- Remove the bundled libmediainfo.so & symlink to libmediainfo.so from nix

Filebot with this fix
```
$ ./result/bin/filebot -script fn:sysinfo
FileBot 5.1.7 (r10514)
JNA Native: 7.0.0
MediaInfo: 25.04
```
Fixes https://github.com/NixOS/nixpkgs/issues/368637
This issue discussion on filebot forum https://www.filebot.net/forums/viewtopic.php?t=14738

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/429413
base-commit: d1d39622f9a09bbdad0813496a94b0fcc1a0dedd
