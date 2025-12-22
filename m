From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nexusmods-app: handle Internet Archive outages and Brotli for `games.json`
Date: Mon, 22 Dec 2025 18:35:56 +0000
Message-ID: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harden the `nexusmods-app` `games.json` update script and FOD against potential Internet Archive replay issues.

After merging #473097, transient issues with the `gamesJson` fixed-output derivation were observed, including:

1. **Temporary outages** — the Internet Archive sometimes returns a `/sry` redirect or an HTML error page.
2. **Inconsistent Brotli compression** — the Internet Archive sometimes serves `games.json` Brotli-compressed, ignoring `Accept-Encoding` headers, which causes hash mismatches if not handled.

This PR adds safeguards so that:

* The update script does not pin an invalid URL or hash if a transient outage occurs *while* running.
* The derivation handles potential Brotli compression for consistent FOD content and hash.
* The update script also handles potential Brotli compression for hash consistency.

**Note:** Only the update script is hardened against outages. Builders without a cached in-store copy of `games.json` could still fail during an Internet Archive outage. This should be uncommon but may require alternative solutions if frequent.

### Changes

* Detect replay redirects (e.g., `/sry`) and exit early in the update script.
* Prefetch `games.json` into the Nix store once (`nix store prefetch-file`).
* Validate that the fetched file is valid JSON before updating the pinned URL and hash.
* Handle potential Brotli-compressed content in both the derivation (`postFetch`) and the update script, ensuring consistent hashes.

### TODO

Consider whether other Internet Archive fetchers are affected by Brotli compression, and possibly introduce a reusable `decompressBrotliHook`. cc @theCapypara

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/473384
base-commit: 6dd5b55337d892a8a441aaad31bf1a4165b453bc
