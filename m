From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: 1.12.2 -> 1.12.3
Date: Tue, 13 Oct 2026 18:04:31 +0000
Message-ID: <573705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573705
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bump angie from 1.12.2 to 1.12.3. Two lines change in `pkgs/servers/http/angie/default.nix`, the `version` and the source `hash`. Nothing else moves.

Upstream release notes are at https://en.angie.software/news/releases/angie-1-12-3/

This is a maintenance release and it carries no security fixes, so I am not opening a backport to any release branch.

**AI assistance.** The change and the build and test runs are the submitter's. The PR text was drafted with Hermes Agent (deepseek-flash) from those verified results and reviewed by the submitter before posting.

###### Test results

The build succeeded on x86_64-linux and all three `passthru.tests` passed, 64 assertions with 0 failures.

- `angie.passthru.tests.angie` (nginx-variants), 2 assertions.
- `angie.passthru.tests.angie-api`, 46 assertions, including the load-bearing check that `.angie.version` reports `1.12.3`.
- `angie.passthru.tests.angie-http3`, 16 assertions, HTTP/3 200 and 404 plus the access-log User-Agent assertion.

###### Known collision

PR #558139 (`angie: skip nginx cross-compilation patches`) is still open, and it inserts a line in this same file directly above the `version` line that this PR changes. Whichever of the two merges second needs a trivial one-line rebase. Flagging it so it reads as expected rather than as a conflict someone missed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573705
base-commit: d78be45c53e8c995e67b357600e737e0d64f83e5
