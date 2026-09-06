From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spoolman: fix static file responses with Starlette 1.0
Date: Sun, 06 Sep 2026 20:15:11 +0000
Message-ID: <560670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560670
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starlette 1.0 removed the `method` argument of `FileResponse`, so Spoolman's static file handler raises a `TypeError` on every asset request and the web UI never loads. This backports the fix from Spoolman 0.24 to the packaged 0.23.1 source, so the runtime copy under `runpath` gets it too.

Fixes #556848.

Built on x86_64-linux with sandboxing. Started spoolman with an SQLite database and fetched the index page and its first JS asset: the asset returns HTTP 500 with the traceback from the issue before, and HTTP 200 after. The python 3.12 `inline-snapshot` test suite currently fails on master, so I built with its checks disabled for this test only; that is unrelated to this change.

Assisted by Claude Code (Claude Fable 5.1) for the issue, fix and tests, and Codex for wording. Leaving this as a draft for my review.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560670
base-commit: 4b8d6eb2316481cf28e545322b34cbb11b1522d4
