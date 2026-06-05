From: "n0rc" <n0rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] necesse-server: 1.2.0-22728942 -> 1.2.0-23522718
Date: Fri, 05 Jun 2026 20:25:56 +0000
Message-ID: <528564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528564
X-GitHub-Login: n0rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates necesse-server to v1.2.0-23522718.

---

Unfortunately, the vendor changed how Necesse server files can be fetched and now uses S3 presigned URLs that expire after one hour instead of static links. This means we need a caching server to keep the files until the package build completes.

To address his, I've reworked the update script to do the following:

  1. Checks vendor website for latest server version and extracts the expiring URL
  2. Sends the new version string to my caching server → the caching server immediately fetches the new server zipfile if it is not cached yet
  4. Downloads the latest server zipfile from vendor to calculate the SRI hash
  5. Updates version and hash of the package

The caching server URL is static and can now be used with `fetchzip` like the previous vendor URL.
The SRI hash comes from the vendor zipfile and ensures that the cached zipfiles are identical.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528564
base-commit: 5b0f84aa7349e94bd4f846dc4fb3606abfeaf45a
