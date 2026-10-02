From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lk-jwt-service: 0.4.4 -> 0.8.0
Date: Fri, 02 Oct 2026 16:20:27 +0000
Message-ID: <569498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569498
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates lk-jwt-service to the latest version. This is a rewrite in rust so the packaging is almost a rewrite.

The nixos test needed fixing for the removed `LIVEKIT_FULL_ACCESS_HOMESERVERS` fallback from v0.5.0 and the changed http body format from v0.7.0.

I added a release note for the `LIVEKIT_FULL_ACCESS_HOMESERVERS` fallback being removed, which is a breaking change.

v0.7.0 ships a `healthcheck` binary, not sure if the nixos test should use that. Switched to that in the second commit, but happy to drop it again.

I have this running successfully on my server and manually tested basic functionality.

Release Notes:
- https://github.com/element-hq/lk-jwt-service/releases/tag/v0.5.0
- https://github.com/element-hq/lk-jwt-service/releases/tag/v0.6.0
- https://github.com/element-hq/lk-jwt-service/releases/tag/v0.7.0
- https://github.com/element-hq/lk-jwt-service/releases/tag/v0.8.0

Fixes https://github.com/element-hq/lk-jwt-service/security/advisories/GHSA-hgg4-fhqx-cj2p
Fixes https://github.com/element-hq/lk-jwt-service/security/advisories/GHSA-rq24-fh66-rq7x

Closes https://github.com/NixOS/nixpkgs/pull/527590
Fixes https://github.com/NixOS/nixpkgs/issues/562332

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569498
base-commit: ce048a78b94a9ec72310a7a4e1a266f3451750aa
