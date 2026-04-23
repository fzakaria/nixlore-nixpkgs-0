From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 10:03:50 +0000
Message-ID: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust package builds using `fetchCargoVendor` have started failing intermittently with HTTP 403 responses when downloading crate tarballs from `https://crates.io/api/v1/crates/<name>/<version>/download`. The failures are not caused by any recent change in nixpkgs, they're triggered server-side by crates.io, which has begun blocklisting specific `python-requests/<version>` User-Agent strings. Testing directly against crates.io confirms this: `python-requests/2.32.5` and `python-requests/2.33.1` both return 403, while older versions, empty UAs, and any custom string return 302 as expected.

`fetch-cargo-vendor-util.py` builds its `requests.Session` without overriding the default User-Agent, so every tarball request goes out as `python-requests/<version>` and gets rejected. This also lines up with crates.io's long-standing published policy asking clients to identify themselves with a contact URL (https://crates.io/data-access), which the default UA doesn't satisfy.

The fix is a one-line change in `create_http_session()` to set User-Agent: `nixpkgs fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)` on the session. This identifies the client per crates.io's guidance and sidesteps the version-pattern blocklist. The PR also switches the download URL to `https://static.crates.io/crates/<name>/<version>/download` to bypass the 1 req/s rate limit on the API servers, as recommended by the crates.io maintainer in [rust-lang/crates.io#13482](https://github.com/rust-lang/crates.io/issues/13482).

Landing this naively would change `fetch-cargo-vendor-util.py`, which is an input to both the FOD `vendorStaging` stage (where HTTP downloads happen and the UA matters) and the input-addressed `-vendor` `runCommand` stage (where it doesn't). Even though `vendorStaging` is an FOD and its output path is stable, touching the util referenced by the `-vendor` stage rewrites every downstream `buildRustPackage` derivation in the tree, a mass rebuild that has to go through `staging`. To avoid that, `fetch-cargo-vendor-util.py` is left untouched and the fix is applied in a parallel copy `fetch-cargo-vendor-util-v2.py` that's wired only into the FOD. Since the FOD output is content-addressed by declared hash, the rest of the world sees no change. The duplication is deliberate and temporary, it can be collapsed back into a single file on the next `staging` cycle.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512735
base-commit: 57ab3385d82fb5b04f218d745e652739b5422149
