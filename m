From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: use rev instead of tag
Date: Mon, 29 Dec 2025 14:35:35 +0000
Message-ID: <475060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475060
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

As [mentioned here](https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3696598166), [this code comment](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/generic.nix#L192) is misleading.
```nix
src = fetchFromGitHub {
  owner = "postgres";
  repo = "postgres";
  # rev, not tag, on purpose: allows updating when new versions
  # are "stamped" a few days before release (tag).
  inherit hash rev;
};
```
I suspect that the intention is to download `https://github.com/postgres/postgres/archive/REL_18_1.tar.gz` rather than `https://github.com/postgres/postgres/archive/refs/tags/REL_18_1.tar.gz`.

The updated download link works:
```
 wget https://github.com/postgres/postgres/archive/REL_18_1.tar.gz
--2025-12-29 15:29:54--  https://github.com/postgres/postgres/archive/REL_18_1.tar.gz
Resolving github.com (github.com)... 140.82.121.3
Connecting to github.com (github.com)|140.82.121.3|:443... connected.
HTTP request sent, awaiting response... 302 Found
Location: https://codeload.github.com/postgres/postgres/tar.gz/refs/tags/REL_18_1 [following]
--2025-12-29 15:29:54--  https://codeload.github.com/postgres/postgres/tar.gz/refs/tags/REL_18_1
Resolving codeload.github.com (codeload.github.com)... 140.82.121.10
Connecting to codeload.github.com (codeload.github.com)|140.82.121.10|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: unspecified [application/x-gzip]
Saving to: ‘REL_18_1.tar.gz’

REL_18_1.tar.gz                                [                   <=>                                                                   ]  28,31M  7,28MB/s    in 3,9s    

2025-12-29 15:29:59 (7,27 MB/s) - ‘REL_18_1.tar.gz’ saved [29690303]


 ls REL_18_1.tar.gz
 REL_18_1.tar.gz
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475060
base-commit: 08d231281fbc26e7c1cd716151657f4a9dcc33ac
