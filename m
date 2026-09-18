From: "BrenekH" <BrenekH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lrcget: 2.1.0 -> 2.2.0
Date: Fri, 18 Sep 2026 02:19:29 +0000
Message-ID: <564408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564408
X-GitHub-Login: BrenekH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes: https://github.com/tranxuanthang/lrcget/releases/tag/2.2.0

There are a couple of upstream issues with this release that have been patched around in this PR.

The first is that `npm ci` fails because `package-lock.json` and `package.json` are not synchronized correctly. Adding a patch that modifies `package-lock.json` with the missing packages fixes this issue. Relevant upstream PR: https://github.com/tranxuanthang/lrcget/pull/408

The second issue is the addition of a new indirect dependency (lindera) that downloads a dictionary file during build time. Nix's sandbox prevents the download from working, making it necessary to pre-download the required dictionary files.

This same issue was faced by the `pg_search` package, and the solution in this PR is an adapted version of [the one `pg_search` uses](https://github.com/NixOS/nixpkgs/blob/b1b875982b17dabde9b4a37f3e229e74913e6db3/pkgs/servers/sql/postgresql/ext/pg_search.nix#L27).

Pre-filling the cache relies on lindera extracting and processing the downloaded tarball directly. However, upstream LRCGET currently depends on version 0.43.3 of lindera (via the charabia crate) which has an older version of the caching mechanism that can't use the raw tarballs. By patching charabia to v0.10.0, lindera v5.3.0 gets pulled instead, which can process the tarballs.
Relevant upstream PR: https://github.com/tranxuanthang/lrcget/pull/407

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564408
base-commit: d2a762a6b4c5feb8e417845584edaf1d7fd8118d
